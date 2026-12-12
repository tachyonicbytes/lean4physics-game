# Current release status — 2026-12-12

Comment cleanup: comments/docstrings are 45% shorter; all non-comment Lean source
is unchanged. Build, freshness, metadata, walkthrough and KaTeX checks pass.
Earlier runtime hashes predate this cleanup; the replay was not repeated.
See [the source comparison](comment-only-validation.json).

The game now has 33 playable levels in four worlds. The units source is deferred
and absent from the map. Uniform Motion of a Free Particle starts with positive
mass; Acceleration now concludes by deriving uniform motion from Newton's law.
All four worlds have bosses, and no boss introduces new inventory.

The canonical game build, Game/GameServer freshness, exact world graph, documented
inventory and four generated reading previews pass. The 60 generated math
expressions parse as Markdown math and render with the engine's KaTeX. Ten
archive/trimming fixture tests pass; CI and the ZIP validator expect 33 levels.
Physlib was reused from cache without source compilation. No new physics modules,
local physics definitions, diagrams or optics world were added.

All 33 reference proofs and 16 controls pass with no proof diagnostics, at strict
inventory difficulty 2. The runtime hashes describe the source before the comment cleanup.

The current strict proof replay is recorded in
[model-centred-runtime-validation.json](model-centred-runtime-validation.json).
Earlier proof reports describe previous course layouts. The new introductory and
acceleration lessons change level numbering; use fresh progress for a new playtest.

Apache 2.0 is selected and its full text is in `LICENSE`. Publication still
needs a final browser playthrough, a successful Linux CI artifact and
hosted-import verification. The repository is online; the game has not been
imported into the game server. See [the procedure](PUBLISHING.md).
The review below is historical; its graph, counts and missing-manifest findings
are superseded by this current record.

# Pre-publication review — 2026-12-10

Status: technical preparation is in place; publication is not yet cleared.

## Checks completed

- Reviewed the lesson sequence and physics explanations across all four worlds.
  Clarified the acceleration example: its endpoint data establish a net decrease
  in velocity, not continuous slowing throughout the interval.
- Lean 4.36.0 builds all 34 named exercises in the isolated validation package.
- Game and GameServer importer freshness checks pass there.
- Metadata checks confirm all 34 sources and statement names, the exact four-world
  graph, ordered imports, explicit inventory docs and narrow support modules.
- Every student reading preview is generated from the current lesson source.
  The check caught omitted intermediate hints in the opening-world preview;
  all four previews now include all hints, goals and new inventory.
- The matching engine's frontend passes TypeScript and Vite production builds.
  This is a compilation check, not a browser playtest. It ran with the installed
  Node 22.22.3; CI and the supported preview setup use Node 26.
- The final strict GameServer replay passes all 34 reference proofs and 12 controls
  without proof diagnostics. Controls cover initial hints, wrong-proof and
  current-theorem rejection, and locked tactics on the independent thermal branch.
  See [recorded results](release-runtime-validation.json).
- All 25 imported Physlib source files still match their pinned Git blob audits.
- Nine archive/trimming tests pass. They cover complete layout,
  missing license/runtime/source, a wrong dependency pin, temporary path manifests,
  untrimmed editor indices, unsafe/development paths, and preservation of shared
  read-only cache files during editor-index trimming. These are fixture tests,
  not validation of a real Linux release ZIP.
- With all 9,299 editor indices emptied, game/runtime freshness and strict
  representative proofs from all four worlds pass. The original indices and
  timestamps were restored afterward; shared cache contents were preserved.
  See [trimmed-index checks](release-trim-validation.json).
- Python and shell syntax checks and workflow YAML parsing pass.
- The packaging entry point rejects this macOS validation copy rather than
  presenting it as a hosting build.

The local offline package contains copied dependencies and a Lake-generated
path manifest. These successful checks do not replace a canonical Git dependency
resolution or a Linux CI build.

## Release preparation added

The GitHub workflow now builds/checks changes, installs the matching engine with
Node 26, and replays all lessons. On main/manual runs it trims editor indices,
checks importer freshness again, packages the Linux build, validates the ZIP,
and uploads `build-for-server-import`. Import into the public server remains a
manual step. The workflow has not yet run on GitHub.

Reusable commands and scripts:

- `make check`: importer freshness, metadata and reading-preview consistency.
- `make smoke`: socket-free strict proof replay; output under `.lake/release/`.
- `make package`: checked Linux-only packaging; requires the chosen `LICENSE`.
- `python3 scripts/test-release.py`: synthetic archive-validator tests.
- `python3 scripts/check-walkthroughs.py --write`: refresh student previews.

## Outstanding release gates

1. Resolve and retain the canonical Lake-generated Git dependency manifest.
   The final `make update` attempt still failed because terminal Git cannot
   resolve GitHub. No root manifest was fabricated or copied from the offline build.
2. Run the Linux GitHub workflow successfully and check the actual import artifact.
   Its format follows the matching Lean4Game skeleton and importer; no successful
   Linux build, real release ZIP, or hosted import is claimed here.
3. Complete a browser playthrough, including unlocks, hints and saved progress.
   A fresh loopback socket check still returned EPERM in this sandbox. Luna's
   earlier independent student playtest covers the first 12 levels only; the
   remaining worlds have author proof checks.

See [Publishing](PUBLISHING.md) for the concrete steps and commands.
