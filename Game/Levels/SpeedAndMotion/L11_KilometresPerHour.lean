import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 11
Title "Changing the unit"

namespace PhysicsGame

Introduction "The same physical speed has different numerical values in different units.

Physlib's `DimSpeed` describes a nonnegative speed across unit choices. Applying one to `LTMCTUnitChoices.SI` reads it in metres per second. Unlike the signed real quantities in the previous levels, its values use `NNReal`, the nonnegative reals (also written ℝ≥0).

Physlib already proves the exact conversion for one kilometre per hour. Use that result to establish that it is 5/18 of a metre per second. The notation `⟨5 / 18⟩` wraps that number in the dimension tag."

/-- One kilometre per hour is five eighteenths of a metre per second. -/
TheoremDoc PhysicsGame.kilometer_per_hour_in_si as "kilometer_per_hour_in_si" in "Speed and motion"

/-- One kilometre per hour is five eighteenths of a metre per second. -/
Statement kilometer_per_hour_in_si : DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI = ⟨5 / 18⟩ := by
  Hint "Use `exact DimSpeed.oneKilometerPerHour_in_SI`."
  exact DimSpeed.oneKilometerPerHour_in_SI

Conclusion "The factor is 1000/3600 = 5/18: a kilometre contains 1000 metres and an hour contains 3600 seconds. A unit conversion changes the number, while preserving the physical speed."

NewTheorem DimSpeed.oneKilometerPerHour_in_SI
NewDefinition DimSpeed DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI NNReal

end PhysicsGame
