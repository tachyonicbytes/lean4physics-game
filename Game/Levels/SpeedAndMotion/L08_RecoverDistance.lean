import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 8
Title "Speed times time"

namespace PhysicsGame

Introduction "The relation “average speed = distance / duration” also lets us recover the distance by multiplying by the duration.

The duration must be nonzero to cancel it. A physical measurement interval has positive duration, but the weaker hypothesis `htime : duration.val ≠ 0` is enough for this algebraic step.

Rewrite to numerical values, then apply `div_mul_cancel₀` with `htime`. The statement is about numerical values in the same consistent unit choice."

/-- Multiplying a length-over-time value by its nonzero duration recovers the length value. -/
TheoremDoc PhysicsGame.recover_distance_value as "recover_distance_value" in "Speed and motion"

/-- Multiplying a length-over-time value by its nonzero duration recovers the length value. -/
Statement recover_distance_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (htime : duration.val ≠ 0) :
    (distance / duration).val * duration.val = distance.val := by
  Hint "First use `rw [← WithDim.val_div_val]`."
  rw [← WithDim.val_div_val]
  Hint "The cancellation theorem needs the denominator to be nonzero: `exact div_mul_cancel₀ distance.val htime`."
  exact div_mul_cancel₀ distance.val htime

Conclusion "The nonzero condition matters. Lean's division is defined even at zero, so it is our responsibility to state the physical domain where cancellation is valid."

NewTheorem div_mul_cancel₀

end PhysicsGame

