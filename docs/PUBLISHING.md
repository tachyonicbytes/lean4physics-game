# Publishing Exploring Physlib

The game has 33 lessons in four worlds. Publication preparation is in place;
the repository is online, but the game has not been imported into a public
game server. The project is licensed under Apache 2.0; see
[LICENSE](../LICENSE).

## Decisions and checks still needed

- Preserve the root Apache 2.0 `LICENSE` and the dependency license files when
  packaging the game.
- Keep the canonical Lake-generated Git dependency manifest already present at
  the root. Do not copy the temporary path manifest from the offline validation
  package: it is deliberately rejected by the archive validator.
- Obtain a successful Linux GitHub Actions run and inspect the resulting
  `build-for-server-import` artifact. This has not run in this session.
- Complete a browser playthrough of all four worlds, including world unlocks and the revised level numbering,
  theorem/tactic inventory, optional hints, and saved progress after reload.
  The sandbox denies listening sockets, so browser checks remain outstanding.

## Local checks

From the repository root, with network access and Lean installed:

```sh
make update
make cache
make build
make check
make setup-preview
make smoke
python3 scripts/test-release.py
make serve
```

Use Node 26 for the matching preview engine. The physics game runs on
<http://localhost:3001/g/local/physics>, leaving the quantum game's ports free.

`make cache-physlib` reuses or downloads the pinned Physlib cache. `make build`
checks its required modules with compilation disabled first and refuses a cache
miss instead of compiling Physlib.

`make check` verifies game/runtime freshness, all 33 metadata entries, the world
map, documented inventory and reading-preview freshness. Regenerate previews
with `python3 scripts/check-walkthroughs.py --write` after editing lesson text.

`make smoke` first parses generated Markdown and checks its LaTeX with the preview
engine’s KaTeX, then invokes the matching engine's real proof-check functions over
standard I/O, with strict inventory difficulty 2 and no pre-supplied inventory.
It replays every reference proof, checks initial hints and rejection controls,
and writes `.lake/release/runtime-validation.json`. These author checks do not
replace a browser or independent learner playtest.

The offline package can be checked without pretending it is the canonical build:

```sh
PHYSICS_SOURCE=/path/to/lean4physics-game
LAKE_CACHE_DIR=/tmp/physics-lake-cache LAKE_ARTIFACT_CACHE=false \
  make -f "$PHYSICS_SOURCE/Makefile" check
```

Run that command with `/tmp/physics-validation` as the working directory after
synchronising the project's sources, scripts, docs and Makefile into it. The
actual imported Physlib sources must still match the pinned source audits.

## Linux build artifact

The workflow at `.github/workflows/build.yml` builds and checks pull requests
and pushes. It also prepares an import artifact on pushes to `main` and on a
manual workflow dispatch. It does not publish or import the game automatically.

The release steps:

1. Resolve the real Git dependencies, restore Mathlib and Physlib caches, build Game and
   GameServer, and run metadata, preview-freshness and archive-validator tests.
2. Install the matching v4.36.0 engine with Node 26 and replay all 33 proofs.
3. Empty `.ilean` editor-index files, retaining the placeholders Lake needs.
4. Check `lake build --no-build` and `lake build --no-build GameServer` after
   trimming, then create `dist/game.zip` with `make package`.
5. Validate its layout, pinned Git manifest, game metadata, level sources,
   compiled objects, runtime, license files and index placeholders. Root Git
   metadata and the development engine are excluded. Dependency Git directories,
   including empty directories, are preserved. The archive disables Physlib’s
   local artifact cache in its Lake configuration because the server is read-only;
   the pinned Physlib source files are unchanged.
6. Extract the archive into a fresh directory and check every dependency revision
   and both importer freshness commands with a fresh home and read-only files.
7. Upload the ZIP as `build-for-server-import` and print manual import
   instructions in the workflow summary.

Hosting archives must be built on Linux. The packaging script refuses a macOS
build and rejects the offline path-dependency manifest. Archive-validator tests
use synthetic fixtures; passing those tests is not a successful Linux import.

## Manual publication after the checks pass

Follow the matching engine's
[publishing guide](https://github.com/leanprover-community/lean4game/blob/v4.36.0/doc/game/publish_game.md).
After a successful artifact is available, visit
<https://adam.math.hhu.de/import> and enter the GitHub owner and repository.
After import reports Done with no incomplete-build warnings, check the game at
`https://adam.math.hhu.de/g/OWNER/REPOSITORY` and replay a representative level
in each world on the hosted build.

A listing on the server's main page is a separate manual request to its
maintainers. Importing the game or messaging maintainers requires a separate
explicit request.
