import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 7
Title "Twenty metres in four seconds"

namespace PhysicsGame

Introduction "A runner travels 20 metres in 4 seconds. Show that their average speed is 5 metres per second.

The hypotheses give the measured values. First rewrite the quotient using the previous library theorem, then rewrite with `hdistance` and `hduration`.

You now have a numerical equality over the real numbers. The new tactic `norm_num` checks arithmetic such as `20 / 4 = 5`.

Average speed describes the whole interval; it does not assert that the runner moved at constant speed."

/-- Twenty metres travelled in four seconds gives average speed five metres per second. -/
TheoremDoc PhysicsGame.average_speed_example as "average_speed_example" in "Speed and motion"

/-- Twenty metres travelled in four seconds gives average speed five metres per second. -/
Statement average_speed_example (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hdistance : distance.val = 20) (hduration : duration.val = 4) :
    (distance / duration).val = 5 := by
  Hint "Expose the numerical division and insert the measurements: `rw [← WithDim.val_div_val, hdistance, hduration]`."
  rw [← WithDim.val_div_val, hdistance, hduration]
  Hint "Use `norm_num` to check the arithmetic."
  norm_num

Conclusion "Your first numerical physics calculation used actual Physlib quantities, with their dimensions carried by their types."


end PhysicsGame

