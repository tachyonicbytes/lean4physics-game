import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 4
Title "The length part of speed"

namespace PhysicsGame

Introduction "Average speed is distance travelled divided by elapsed time. Its dimension is therefore length multiplied by inverse time:

`Dimension.L𝓭 * Dimension.T𝓭⁻¹`

Multiplying dimensions adds their exponents. The theorem `Dimension.length_mul` expresses that rule for the length exponent.

Use it to open the product. Then use the length exponents of length and inverse time. The inventory includes `neg_zero` and `add_zero` to finish the arithmetic."

/-- The speed dimension has length exponent one. -/
TheoremDoc PhysicsGame.speed_length_dimension as "speed_length_dimension" in "Speed and motion"

/-- The speed dimension has length exponent one. -/
Statement speed_length_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).length = 1 := by
  Hint "Use `rw [Dimension.length_mul, Dimension.L𝓭_length, Dimension.inv_length, Dimension.T𝓭_length]`."
  rw [Dimension.length_mul, Dimension.L𝓭_length, Dimension.inv_length, Dimension.T𝓭_length]
  Hint "The goal is now arithmetic with zero. Use `rw [neg_zero, add_zero]`."
  rw [neg_zero, add_zero]

Conclusion "Speed has length exponent 1. Doubling a unit of length changes how we write a speed, too."

NewTheorem Dimension.length_mul Dimension.inv_length Dimension.T𝓭_length neg_zero add_zero

end PhysicsGame
