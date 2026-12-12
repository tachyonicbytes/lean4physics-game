import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 2
Title "A temperature rise"

namespace PhysicsGame

Introduction "An object starts at 300 K and finishes at 350 K. Find the temperature rise by subtracting the initial reading from the final reading.

$$
\\Delta T=350\\ \\mathrm{K}-300\\ \\mathrm{K}=50\\ \\mathrm{K}.
$$

Writing `(T : ℝ)` views a Physlib temperature as an ordinary real number so we can subtract. Temperature rises can have either sign even though absolute temperature readings are nonnegative. Kelvin and Celsius temperature differences have the same numerical size.

A rise of 50 K is not an amount of heat. Relating transferred energy to temperature change would also require a material model, such as a heat capacity."

/-- The given initial and final absolute temperatures differ by fifty. -/
TheoremDoc PhysicsGame.temperature_rise as "temperature_rise" in "Thermodynamics"

/-- The given initial and final absolute temperatures differ by fifty. -/
Statement temperature_rise (cold hot : Temperature) (hcold : (cold : ℝ) = 300)
    (hhot : (hot : ℝ) = 350) : (hot : ℝ) - (cold : ℝ) = 50 := by
  Hint "Insert the two absolute readings, then subtract."
  Hint (hidden := true) "Use `rw [hhot, hcold]` followed by `norm_num`."
  rw [hhot, hcold]
  norm_num

Conclusion "The temperature rise is 50 K. This calculation describes a change of state without asserting how much energy was transferred."



end PhysicsGame
