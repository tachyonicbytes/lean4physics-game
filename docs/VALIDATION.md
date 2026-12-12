# Validation status — 2026-12-12

Comment cleanup: comments/docstrings are 45% shorter; all non-comment Lean source
is unchanged. Build, freshness, metadata, walkthrough and KaTeX checks pass.
Earlier runtime hashes predate this cleanup; the replay was not repeated.
See [the source comparison](comment-only-validation.json).

There are 33 playable levels: UniformMotion 9, Acceleration 8, Thermodynamics 8,
and MomentumEnergy 8. UniformMotion is the sole root; it leads to Acceleration
and Thermodynamics, and Acceleration leads to MomentumEnergy. SpeedAndMotion's
12 source lessons are deferred and do not appear in generated world metadata.

The canonical root game build and Game/GameServer freshness checks pass using
cached Physlib. No Physlib source compilation was run. Metadata checks verify the
exact graph, all source statements, ordered imports, inventory documentation,
and a final boss with no new inventory in each world. Four reading previews match
the authored sources. Ten archive/trimming fixture tests pass.

The engine's Markdown math parser recognises 60 generated math expressions and
its KaTeX renders all of them without errors. `make smoke` now includes this check.
This verifies syntax and rendering output, not the complete browser layout.

All 33 reference proofs and 16 controls pass with no proof diagnostics, at strict
inventory difficulty 2. The runtime hashes describe the source before the comment cleanup.

The current strict proof replay is recorded in
[model-centred-runtime-validation.json](model-centred-runtime-validation.json).
It uses the actual matching GameServer at difficulty 2 with no supplied inventory.
The earlier [42-level report](momentum-energy-runtime-validation.json) and
[34-level report](motion-first-runtime-validation.json) are historical.

The opening and acceleration level numbers changed, so older saved progress is
not a fresh playtest baseline. A browser playthrough and Linux release artifact
remain outstanding; Luna's earlier independent playtest covers the deferred
SpeedAndMotion source only. No independent learner test or publication of this
revision is claimed.

The records below describe earlier versions and their environment limits.

## Earlier validation — 2026-12-10


The four-world game has passed a Lean build, metadata checks, and live GameServer
proof checks in an **isolated offline validation package**. A browser playtest
and the canonical root dependency resolution remain unverified.

A later [pre-publication review](RELEASE_CHECKS.md) records the current release
preparation, final replay and outstanding gates.

## What passed

- Lean 4.36.0 compiled all 34 named exercises and generated the game metadata.
- GameServer 4.36.0 is built, including the runtime needed to check player proofs.
- Lake freshness checks for the game and GameServer passed in the validation package.
- `scripts/check-game.py` verified the four-world/34-level metadata, source-to-metadata
  statement names, ordered unique imports, explicit inventory documentation, and
  narrow answer-free support import.
- The engine's actual `startInstance` and `checkProof` functions accepted every
  reference proof at difficulty 2 (strict inventory), with no step diagnostics.
  An intentionally invalid proof was rejected.
- Shell and Python syntax checks passed for the repository scripts.

See the [current 34-level runtime results](thermodynamics-runtime-validation.json)
and the [original opening-world results](runtime-validation.json). These are
author smoke checks. The separate Luna playtest below covers the first world.

## Thermodynamics validation

The thermal branch adds eight levels directly after SpeedAndMotion, for 34 levels
in four worlds. The graph is exactly SpeedAndMotion → UniformMotion → Acceleration,
plus SpeedAndMotion → Thermodynamics. It does not impose a calculus prerequisite
on the thermal branch. All 34 reference proofs passed live GameServer checks at
strict inventory difficulty 2, without diagnostics. The final game build,
Game/GameServer freshness checks, and expanded metadata checker passed in the
isolated package.

Controls verified an invalid temperature proof cannot complete the
level, current-theorem use is rejected, `have` remains locked before thermal
level 7, and `linarith` remains locked before level 8. All eight thermal levels
have initial visible strategy and hidden fallback hint flags. These are author
checks, not a separate student-agent or browser playtest.

The 14-module Physlib temperature/ideal-gas import closure matches the pinned
Git blob hashes: see [source audit](thermodynamics-source-audit.json). The cached
IdealGas/Basic.lean lacked the conserved-product lemma, so only that file in the
isolated copy was replaced with its exact pinned source via the GitHub connector.
The combined four-world Physlib closure has 25 distinct verified modules. No
root dependency pin or manifest was changed.

The new support module contains imports and commentary only. The exercises use
Physlib's Temperature, entropy function and isentropic relations directly. The
final c = 1 compression is an illustrative specialisation, not a universal gas
parameter or a first-law derivation. Read the [thermal walkthrough](THERMODYNAMICS.md).
Root fetching and browser socket restrictions below remain unchanged.

## Acceleration validation

The acceleration world added six levels after UniformMotion, for 26 levels in three
ordered worlds. All 26 reference proofs passed live GameServer checks at strict
inventory difficulty 2 without diagnostics. The build, game/GameServer freshness
checks, and expanded metadata/documentation checker passed in the isolated
validation package.

Controls rejected an invalid acceleration proof and use of the current exercise
theorem to solve itself. They also confirmed that `have` remains locked until
Acceleration level 2. Initial goals in all six new levels exposed both a visible
strategy hint and a hidden fallback hint.

This world uses the same already-audited Physlib import closure as UniformMotion;
there are no additional Physlib imports, support lemmas or local physics types.
The final exercise applies `FreeParticle.velocity_const_of_zero_acc` with its
`ContDiff ℝ 2 q` hypothesis. Author checks do not constitute an independent
student-agent playtest; Luna's student pass still covers only the first 12 levels.
Browser and canonical root build restrictions below are unchanged. Read the
[Acceleration walkthrough](ACCELERATION.md) to review the six lessons.

## Uniform motion validation

The second world adds eight compiled levels after SpeedAndMotion. All eight
reference proofs, and all 12 first-world regression proofs, passed strict live
GameServer checking with no diagnostics. The explicit dependency
SpeedAndMotion → UniformMotion, metadata names, ordered level imports, and
inventory documentation passed the updated checker.

Control checks confirmed that `rfl`, introduced in UniformMotion, remains locked
in the opening world, and that referencing the current exercise theorem cannot
solve that exercise. An initial empty proof in UniformMotion level 1 confirmed
that the strategy hint is visible and the solution hint carries the hidden flag.
Each of the eight new levels has an optional fallback hint in its source.

The new import closure for `Physlib.ClassicalMechanics.FreeParticle.Basic` has
nine modules. Two differed in the local source cache: `Time/Derivatives.lean` and
`Relativity/Tensors/RealTensor/Vector/Basic.lean`. Their exact pinned contents
were retrieved through the GitHub connector into the isolated validation copy.
All nine files now match the pinned commit's Git blob hashes; see the
[new source audit](uniform-motion-source-audit.json). Together with the opening
world's 14-module closure, 23 distinct imported Physlib modules are verified.
The root pin and package configuration are unchanged.

`Game/Support/UniformMotion.lean` contains one project-authored pure real
calculus certificate, proved using Mathlib's affine derivative rules. It defines
no physics objects or motion laws. Exercise velocity results are proved in the
level files, and later levels explicitly reuse earlier earned results.

UniformMotion has not yet had a separate student-agent or browser playtest.
Read the [new world walkthrough](UNIFORM_MOTION.md) to review its teaching text.

## Supervised Luna playtest

After the original author checks, a separate `gpt-6-luna` agent played all 12 first-world levels in
order, under supervision, using only the student-facing text, goals, unlocked
inventory, documentation and hints. The agent did not receive the authoring
conversation or reference solutions. Checks used the actual engine and strict
inventory difficulty 2 through a socket-free interface.

All 12 final submissions completed with no diagnostics. The supervisor verified
this against the recorded transcript and confirmed the authored Lean sources
were unchanged throughout the pass. There were no game blockers. Two rejected
submissions were an extra locked `rfl` after a solved goal and a partial proof
submitted as a replacement through the test wrapper. A separate incomplete
submission was valid and simply left a goal.

The main optional teaching improvement is to make some verbatim solution hints
fallback hints, leaving more independent proof assembly. No lesson edits were
needed to complete the playtest. This model-based student pass does not replace
a human learner study or a browser UI test.

- [Luna's report](playtests/luna-2026-12-10.md)
- [Supervisor-verified results and source hashes](playtests/luna-2026-12-10-results.json)
- [Recorded student transcript](playtests/luna-2026-12-10-transcript.jsonl)

## Why an isolated package was used

Terminal Git cannot resolve GitHub, including when bypassing the machine's
HTTPS-to-SSH rewrite. Resolving the pinned Physlib dependency from this repository
therefore still fails. No root `lake-manifest.json` was invented, no pin was
changed, and no library was replaced by local physics definitions.

Existing local Lean 4.36 dependencies were copied into
`/tmp/physics-validation/.lake/packages`. The validation package uses temporary
path dependencies and a Lake-generated manifest. It is not the distributable
project manifest. Other projects' source and preview checkouts were not edited.

The complete Physlib import closure of `Physlib.Units.WithDim.Speed` comprises
14 modules. Every copied file was compared with the Git blob hash in the
pinned commit's recursive GitHub tree. **All 14 matched.** The
[source audit](physlib-source-audit.json) records expected and actual hashes.
The copied Mathlib dependency is the project's required v4.36.0 release.

The larger local Physlib checkout is at another revision; only the fully
verified import closure is used by this game. The validation does not claim that
the entire local checkout equals the pinned revision.

The isolated package was built using:

```sh
LAKE_CACHE_DIR=/tmp/physics-lake-cache LAKE_ARTIFACT_CACHE=false lake build
LAKE_CACHE_DIR=/tmp/physics-lake-cache LAKE_ARTIFACT_CACHE=false lake build --no-build
LAKE_CACHE_DIR=/tmp/physics-lake-cache LAKE_ARTIFACT_CACHE=false lake build --no-build GameServer
python3 scripts/check-game.py
```

The cache settings keep writes inside writable directories. The temporary
path-dependency setup emits a batteries manifest-kind warning; the compiled
exercise proofs and runtime checks have no diagnostics. It should not be
committed as a replacement for the canonical pinned dependency setup.

## Preview

An independent copy of the matching v4.36.0 engine, including installed
JavaScript dependencies, is available in this repository's ignored
`vendor/leangame`. `vendor/physics` points to this project, as expected.
An additional temporary `vendor/physics-preview` link points to the built
validation package.

Starting the frontend on port 3001 and backend on 8001 was attempted.
The sandbox denied listening sockets (`EPERM`), so no running URL or browser
playtest is claimed. Runtime checks instead invoked the engine's proof-check
functions directly, communicating with Lean over standard I/O without listening sockets.

For an immediate browser review from an ordinary terminal, while the temporary
validation package still exists, run from this project's root:

```sh
cd vendor/leangame
CLIENT_PORT=3001 PORT=8001 LAKE_CACHE_DIR=/tmp/physics-lake-cache LAKE_ARTIFACT_CACHE=false npm start
```

Then open <http://localhost:3001/g/local/physics-preview>.
This is the temporary offline build; `make serve` remains the canonical
command once root dependencies have resolved.

The installed Node version in this session is 22.22.3. Backend smoke checks
ran successfully with it; the documented supported preview target is Node 26.
Use Node 26 for frontend review.

The [student walkthrough](FIRST_WORLD.md) provides all lesson text and goals
without requiring a server.

## Remaining release checks

Once terminal Git access is available, run the standard root workflow:

```sh
make update
make cache
make build
make check
make setup-preview
make serve
```

Keep the dependency manifest that Lake generates, and perform a browser
playtest on the canonical build. A Linux import-artifact workflow and packaging
checks are now prepared; see [Publishing](PUBLISHING.md) and the
[pre-publication review](RELEASE_CHECKS.md). The project uses Apache 2.0 and its
repository is online; a hosted game import remains outstanding.
