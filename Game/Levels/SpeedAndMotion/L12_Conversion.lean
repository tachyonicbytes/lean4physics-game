import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 12
Title "Thirty-six kilometres per hour"

namespace PhysicsGame

Introduction "A cyclist travels at 36 kilometres per hour. Convert this speed to metres per second.

The notation `36 • speed` means scaling the physical quantity by 36. It scales its numerical value in every unit system.

Use `change` to display the same goal as numerical multiplication:

`change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`

This does not assume a conversion factor: it only opens the definitions of scaling and value. Then rewrite using the conversion theorem and finish with `norm_num`."

/-- Thirty-six kilometres per hour is ten metres per second. -/
TheoremDoc PhysicsGame.thirty_six_kmh_in_si as "thirty_six_kmh_in_si" in "Speed and motion"

/-- Thirty-six kilometres per hour is ten metres per second. -/
Statement thirty_six_kmh_in_si :
    (((36 : NNReal) • DimSpeed.oneKilometerPerHour) LTMCTUnitChoices.SI).val = 10 := by
  Hint "Expose the numerical scaling with `change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`."
  change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10
  Hint "Insert the conversion factor using `rw [DimSpeed.oneKilometerPerHour_in_SI]`, then calculate."
  rw [DimSpeed.oneKilometerPerHour_in_SI]
  norm_num

Conclusion "You have checked the dimensions of speed, calculated average speed and signed average velocity, and converted a physical speed between units.

Next we can describe position as a function of time and investigate uniform motion. That will connect these interval calculations to Physlib's trajectory and velocity APIs."


end PhysicsGame
