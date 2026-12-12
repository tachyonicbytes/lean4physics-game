import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 2
Title "Time has its own dimension"

namespace PhysicsGame

Introduction "A duration also has a dimension. Physlib calls it `Dimension.T𝓭`, and `.time` reads the time exponent.

Prove that a duration has time exponent 1. Find the matching library theorem in the inventory.

These dimensions use Physlib's LTMCT basis: length, time, mass, charge and temperature."

/-- The time exponent of the time dimension is one. -/
TheoremDoc PhysicsGame.time_dimension as "time_dimension" in "Speed and motion"

/-- The time exponent of the time dimension is one. -/
Statement time_dimension : Dimension.T𝓭.time = 1 := by
  Hint "Look for `Dimension.T𝓭_time` in the inventory."
  exact Dimension.T𝓭_time

Conclusion "Length and time are the two ingredients we need for speed."

NewTheorem Dimension.T𝓭_time
NewDefinition Dimension.time Dimension.T𝓭

end PhysicsGame

