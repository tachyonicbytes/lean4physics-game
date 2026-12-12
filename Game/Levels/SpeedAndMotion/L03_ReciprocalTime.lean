import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 3
Title "Per second"

namespace PhysicsGame

Introduction "The word “per” introduces division. In metres per second, time appears in the denominator.

Physlib writes an inverse dimension using `⁻¹`. Its theorem `Dimension.inv_time d` tells us that the time exponent of `d⁻¹` is the negative of the time exponent of `d`.

Use `rw [Dimension.inv_time]`, then the time-dimension theorem from the previous level."

/-- The reciprocal time dimension has time exponent minus one. -/
TheoremDoc PhysicsGame.reciprocal_time_dimension as "reciprocal_time_dimension" in "Speed and motion"

/-- The reciprocal time dimension has time exponent minus one. -/
Statement reciprocal_time_dimension : Dimension.T𝓭⁻¹.time = -1 := by
  Hint "First use `rw [Dimension.inv_time]` to read the exponent of an inverse."
  rw [Dimension.inv_time]
  Hint "Now replace `Dimension.T𝓭.time` using `rw [Dimension.T𝓭_time]`."
  rw [Dimension.T𝓭_time]

Conclusion "An inverse time has exponent −1. This is the time part of the dimension of speed."

NewTheorem Dimension.inv_time

end PhysicsGame

