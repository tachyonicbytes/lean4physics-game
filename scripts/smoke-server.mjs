/** Replay proofs through GameServer without sockets. */
import fs from 'node:fs/promises';
import path from 'node:path';
import { createHash } from 'node:crypto';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { parseArgs } from 'node:util';

const project = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const { values } = parseArgs({ options: {
  'game-root': { type: 'string', default: project },
  'engine-root': { type: 'string', default: path.join(project, 'vendor/leangame') },
  output: { type: 'string' },
} });
const root = path.resolve(values['game-root']);
const engine = path.resolve(values['engine-root']);
const output = path.resolve(values.output ?? path.join(root, '.lake/release/runtime-validation.json'));
const load = name => import(pathToFileURL(path.join(engine, 'server/src', name)).href);
const { startInstance, stopInstance } = await load('lean/leanInstances.ts');
const { checkProof } = await load('lean/proofCheck.ts');
const game = JSON.parse(await fs.readFile(path.join(root, '.lake/gamedata/game.json'), 'utf8'));
const results = [], controls = [];
const hashes = {};
const digest = data => createHash('sha256').update(data).digest('hex');
for (const name of ['Game.lean', 'lean-toolchain', 'lakefile.lean']) {
  hashes[name] = digest(await fs.readFile(path.join(root, name)));
}

function proofFromSource(source, level) {
  const levels = source.split(/^Level (\d+)\s*$/m);
  const index = levels.findIndex((part, i) => i % 2 === 1 && Number(part) === level);
  if (index < 0) throw new Error(`Missing level ${level}`);
  source = levels[index + 1];
  const start = source.search(/^Statement\b/m);
  if (start < 0) throw new Error('Missing Statement');
  const header = source.indexOf(':= by\n', start);
  if (header < 0) throw new Error('Missing reference proof');
  let body = source.slice(header + ':= by\n'.length).split('\nConclusion ')[0];
  // Strip hints; preserve goal bullets.
  const hint = /^([ \t]*(?:·[ \t]*)?)Hint(?:\s*\([^"\n]*\))?\s*"/m;
  for (let match; (match = hint.exec(body));) {
    let end = match.index + match[0].length;
    while (end < body.length) {
      if (body[end] === '\\') end += 2;
      else if (body[end++] === '"') break;
    }
    body = body.slice(0, match.index) + (match[1].includes('·') ? match[1].trimEnd() : '') + body.slice(end);
  }
  return body.split('\n').filter(line => line.trim()).map(line => line.startsWith('  ') ? line.slice(2) : line);
}

const instance = startInstance(root, { owner: 'local', repo: 'physics' });
const check = (world, level, tactics) => checkProof({ instance, world, level,
  difficulty: 2, inventory: [], tactics });
const diagnostics = result => result.steps.flatMap(step => step.diagnostics ?? []);
function requireControl(name, passed) {
  controls.push({ check: name, passed: Boolean(passed) });
  if (!passed) throw new Error(`Control failed: ${name}`);
}
let failure;
try {
  for (const [world, count] of Object.entries(game.worldSize)) {
    const initial = await check(world, 1, []);
    const hints = initial.steps[0]?.goals[0]?.hints ?? [];
    requireControl(`${world}: initial goal and visible strategy hint`,
      !initial.completed && hints.some(hint => !hint.hidden));
    if (world !== 'SpeedAndMotion') {
      requireControl(`${world}: optional fallback hint`, hints.some(hint => hint.hidden));
    }
    for (let level = 1; level <= count; level++) {
      const metadata = JSON.parse(await fs.readFile(path.join(root, '.lake/gamedata',
        `level__${world}__${level}.json`), 'utf8'));
      const filename = metadata.module.replaceAll('.', '/') + '.lean';
      const source = await fs.readFile(path.join(root, filename), 'utf8');
      hashes[filename] = digest(source);
      const result = await check(world, level, proofFromSource(source, level));
      const item = { world, level, title: metadata.title, completed: result.completed,
        diagnostics: diagnostics(result) };
      results.push(item);
      console.log(`${world} ${level}/${count}: ${item.completed && !item.diagnostics.length ? 'PASS' : 'FAIL'}`);
      if (!item.completed || item.diagnostics.length) {
        failure = result;
        throw new Error(`Reference proof failed: ${world} ${level}`);
      }
    }
  }
  const invalid = await check('Thermodynamics', 2, ['exact hcold']);
  requireControl('incorrect temperature proof rejected', !invalid.completed && diagnostics(invalid).length);
  const circular = await check('Thermodynamics', 8,
    ['exact PhysicsGame.isentropic_compression_volume R s₀ U₀ V₀ N₀ N Vb hVb hN hU₀ hV₀ hR hS']);
  requireControl('current exercise cannot prove itself', !circular.completed &&
    diagnostics(circular).some(d => d.message.includes('not unlocked')));
  for (const [world, level, tactic] of [
    ['UniformMotion', 1, 'funext'], ['Thermodynamics', 2, 'linarith'],
    ['Thermodynamics', 2, 'have h := hcold'],
  ]) {
    const result = await check(world, level, [tactic]);
    requireControl(`${world} ${level}: ${tactic.split(' ')[0]} remains locked`,
      !result.completed && diagnostics(result).some(d => d.message.includes('not unlocked')));
  }
  const wrongMomentum = await check('MomentumEnergy', 1,
    ['exact hmass']);
  requireControl('incorrect momentum proof rejected',
    !wrongMomentum.completed && diagnostics(wrongMomentum).length);
  const prematureConservation = await check('MomentumEnergy', 1,
    ['exact FreeParticle.kineticEnergy_conserved s q']);
  requireControl('unintroduced conservation theorem cannot bypass the lessons',
    !prematureConservation.completed && diagnostics(prematureConservation).some(d => d.message.includes('not available in this game')));
  const missingSmoothness = await check('MomentumEnergy', 8,
    ['exact PhysicsGame.newtons_law_uniform_motion s q hLaw']);
  requireControl('the dynamics result requires the smoothness argument',
    !missingSmoothness.completed && diagnostics(missingSmoothness).length);
  console.log(`All ${results.length} reference proofs and ${controls.length} controls passed.`);
} catch (error) {
  failure ??= { message: String(error) };
  process.exitCode = 1;
  console.error(error);
} finally {
  stopInstance(instance.id);
  await fs.mkdir(path.dirname(output), { recursive: true });
  await fs.writeFile(output, JSON.stringify({ checkedAt: new Date().toISOString(), difficulty: 2,
    sourceSha256: hashes, results, controls, ...(failure ? { failure } : {}) }, null, 2) + '\n');
}
// Stop the engine's cleanup timer.
process.exit(process.exitCode ?? 0);
