import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 6
Title "A quantity with units"

namespace PhysicsGame

Introduction "A dimension alone has no numerical magnitude. Physlib's `WithDim d ℝ` attaches a dimension `d` to a real numerical value, written `.val`.

Assume a consistent choice of units throughout the calculation: for example, metres for length and seconds for time. Dividing a tagged length by a tagged duration produces a quantity with the speed dimension.

The library theorem `WithDim.val_div_val` relates this division to division of the underlying numbers. It is written in the opposite direction from our goal. A reverse rewrite, `rw [← WithDim.val_div_val]`, will close the goal."

/-- Dividing dimension-tagged length by time divides their numerical values. -/
TheoremDoc PhysicsGame.distance_over_time_value as "distance_over_time_value" in "Speed and motion"

/-- Dividing dimension-tagged length by time divides their numerical values. -/
Statement distance_over_time_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ) :
    (distance / duration).val = distance.val / duration.val := by
  Hint "Rewrite from right to left with `rw [← WithDim.val_div_val]`."
  rw [← WithDim.val_div_val]

Conclusion "Lean keeps the dimension on the quotient while ordinary division computes its value. We use ℝ here, so the same operation can later describe signed velocity."

NewTheorem WithDim.val_div_val
NewDefinition WithDim WithDim.val

end PhysicsGame

