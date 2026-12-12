import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 5
Title "The time part of speed"

namespace PhysicsGame

Introduction "Now find the time exponent of the same speed dimension.

Use `Dimension.time_mul`. A pure length has time exponent zero; an inverse time has time exponent −1. You have already seen how to combine these rules."

/-- The speed dimension has time exponent minus one. -/
TheoremDoc PhysicsGame.speed_time_dimension as "speed_time_dimension" in "Speed and motion"

/-- The speed dimension has time exponent minus one. -/
Statement speed_time_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).time = -1 := by
  Hint "Read the time exponent of the product with `rw [Dimension.time_mul]`."
  rw [Dimension.time_mul, Dimension.L𝓭_time, Dimension.inv_time, Dimension.T𝓭_time, zero_add]

Conclusion "Together, the two exponents give length to the power 1 and time to the power −1: L/T. We can now work with measured quantities."

NewTheorem Dimension.time_mul Dimension.L𝓭_time zero_add

end PhysicsGame
