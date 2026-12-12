/** Check generated Markdown math with the engine's KaTeX. */
import fs from 'node:fs/promises';
import path from 'node:path';
import { createRequire } from 'node:module';
import { fileURLToPath, pathToFileURL } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const require = createRequire(path.join(root, 'vendor/leangame/package.json'));
const load = name => import(pathToFileURL(require.resolve(name)).href);
const [{ unified }, { default: remarkParse }, { default: remarkMath }, { default: katex }] =
  await Promise.all(['unified', 'remark-parse', 'remark-math', 'katex'].map(load));
const parser = unified().use(remarkParse).use(remarkMath);
let formulas = 0;
function render(node, filename) {
  if (node.type === 'math' || node.type === 'inlineMath') {
    try {
      katex.renderToString(node.value, {
        displayMode: node.type === 'math', throwOnError: true, strict: 'error',
      });
    } catch (error) {
      throw new Error(`${filename}: ${error.message}`);
    }
    formulas++;
  }
  for (const child of node.children ?? []) render(child, filename);
}
function check(value, filename) {
  if (typeof value === 'string' && value.includes('$')) render(parser.parse(value), filename);
  else if (value && typeof value === 'object') {
    for (const item of Object.values(value)) check(item, filename);
  }
}
const data = path.join(root, '.lake/gamedata');
for (const name of await fs.readdir(data)) {
  if (name.endsWith('.json')) check(JSON.parse(await fs.readFile(path.join(data, name), 'utf8')), name);
}
if (!formulas) throw new Error('No rendered mathematics found in the generated game.');
console.log(`All ${formulas} generated math expressions render with the engine's KaTeX.`);
