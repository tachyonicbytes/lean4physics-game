import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 1
Title "Absolute temperature"

namespace PhysicsGame

Introduction "Thermodynamics studies thermal states, energy and processes. Start with Physlib's `Temperature`, which wraps a nonnegative real number in a chosen absolute temperature scale.

$$
T=300\\ \\mathrm{K}.
$$

The notation `ℝ≥0` means nonnegative real numbers. `Temperature.ofNNReal` constructs a temperature from one; `.val` reads its nonnegative value. Choose kelvin consistently here and check the value of 300 K using the library theorem.

Zero represents absolute zero. This representation does not imply that any physical cooling process can reach it. Celsius readings need an offset before becoming absolute temperatures; −10 °C is not a negative absolute temperature."

/-- The temperature constructor preserves its value. -/
TheoremDoc PhysicsGame.absolute_temperature_value as "absolute_temperature_value" in "Thermodynamics"

/-- The temperature constructor preserves its value. -/
Statement absolute_temperature_value  : (Temperature.ofNNReal 300).val = 300 := by
  Hint "The constructor and value theorem fit together directly."
  Hint (hidden := true) "Use `exact Temperature.ofNNReal_val 300`."
  exact Temperature.ofNNReal_val 300

Conclusion "A temperature reading depends on a chosen scale. This type uses absolute scales with zero at absolute zero; Celsius is not represented by simply storing its numerical reading."

NewDefinition Temperature Temperature.val Temperature.ofNNReal NNReal
NewTheorem Temperature.ofNNReal_val

end PhysicsGame
