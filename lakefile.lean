import Lake
open Lake DSL

require GameServer from git
  "https://github.com/hhu-adam/GameServer.git" @ "v4.36.0"
require Physlib from git
  "https://github.com/leanprover-community/physlib.git" @
    "d0fd66544a9d230412656f15c2f90395c37bba67"

package PhysicsGame where
  leanOptions := #[
    ⟨`linter.all, false⟩,
    ⟨`pp.showLetValues, true⟩,
    ⟨`tactic.hygienic, false⟩,
    ⟨`maxHeartbeats, 8000000⟩,
    ⟨`maxRecDepth, 4000⟩]

@[default_target]
lean_lib Game where
  needs := #[`@GameServer/GameServer]
