import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 10
Title "Moving in the negative direction"

namespace PhysicsGame

Introduction "An object starts at coordinate 5 metres and finishes at coordinate 1 metre after 2 seconds.

Average velocity is displacement divided by elapsed time. Calculate its signed value by combining the quotient rule, the subtraction rule and the three measurements.

This is one-dimensional average velocity. Its negative sign records direction. The speed at each instant cannot be determined from the endpoints alone."

/-- Moving from coordinate five to one in two seconds gives average velocity minus two. -/
TheoremDoc PhysicsGame.negative_average_velocity as "negative_average_velocity" in "Speed and motion"

/-- Moving from coordinate five to one in two seconds gives average velocity minus two. -/
Statement negative_average_velocity (start finish : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hstart : start.val = 5) (hfinish : finish.val = 1) (htime : duration.val = 2) :
    ((finish - start) / duration).val = -2 := by
  Hint "Use `rw [← WithDim.val_div_val, WithDim.val_sub, hfinish, hstart, htime]`."
  rw [← WithDim.val_div_val, WithDim.val_sub, hfinish, hstart, htime]
  norm_num

Conclusion "The average velocity is −2 metres per second. Its magnitude is 2 metres per second; the average speed is also 2 only if no extra distance was travelled along the way."



end PhysicsGame

