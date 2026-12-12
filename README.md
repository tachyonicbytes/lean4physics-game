# Exploring Physlib

A Lean4Game introduction to physics using definitions and theorems from
[Physlib](https://github.com/leanprover-community/physlib). Players should have
completed the Natural Number Game or have similar Lean experience.

The game has **33 levels across four worlds**, each ending with a boss:

| World | Levels | Final challenge |
| --- | ---: | --- |
| [Uniform Motion of a Free Particle](docs/UNIFORM_MOTION.md) | 9 | Connect average and instantaneous velocity |
| [Acceleration](docs/ACCELERATION.md) | 8 | Derive uniform motion from Newton's law |
| [Momentum and kinetic energy](docs/MOMENTUM_ENERGY.md) | 8 | Prove energy conservation |
| [Temperature and an Ideal Gas](docs/THERMODYNAMICS.md) | 8 | Solve an isentropic compression problem |

Start with uniform motion, then follow acceleration into momentum and energy,
or take the thermodynamics branch. Units and dimensions lessons remain in the
source but are not part of the playable game.

## Build

Install [elan](https://github.com/leanprover/elan), then run:

```sh
make update
make cache
make build
make check
```

The project uses Lean and GameServer **4.36.0**, Mathlib, and Physlib pinned to
`d0fd66544a9d230412656f15c2f90395c37bba67`.

`make cache` restores cached Mathlib and Physlib artifacts. The build requires
cached Physlib imports and stops if they would need compilation. To restore
only Physlib, use `make cache-physlib`.

## Play locally

With Node.js 26 and npm installed:

```sh
make setup-preview
make serve
```

Open <http://localhost:3001/g/local/physics>. The backend uses port 8001.
Run `make smoke` to check equation rendering and replay the reference proofs
with strict inventory checks.

## Project notes

- [Curriculum and Physlib coverage](docs/CURRICULUM.md)
- [Validation status](docs/VALIDATION.md)
- [Release checks](docs/RELEASE_CHECKS.md)
- [Publishing guide](docs/PUBLISHING.md)

Licensed under the [Apache License 2.0](LICENSE). Dependencies retain their
own licenses.

The game is not yet published. See the release checks above before publishing.

Copyright 2026 Iulian Birlica
