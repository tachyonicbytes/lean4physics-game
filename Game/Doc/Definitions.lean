import GameApi
import Game.Support.Physlib

/-- `ℝ≥0`: nonnegative real numbers. -/
DefinitionDoc NNReal as "NNReal" in "Physics"

/-- Physical-dimension exponents over basis B; no unit or numerical value. -/
DefinitionDoc Dimension as "Dimension" in "Physics"

/-- Length exponent in the LTMCT basis. -/
DefinitionDoc Dimension.length as "length" in "Physics"

/-- Time exponent in the LTMCT basis. -/
DefinitionDoc Dimension.time as "time" in "Physics"

/-- Pure length dimension. -/
DefinitionDoc Dimension.L𝓭 as "L𝓭" in "Physics"

/-- Pure time dimension. -/
DefinitionDoc Dimension.T𝓭 as "T𝓭" in "Physics"

/-- `WithDim d M`: a value tagged with dimension d; `⟨x⟩` constructs one. Use consistent units. -/
DefinitionDoc WithDim as "WithDim" in "Physics"

/-- Underlying numerical value of a tagged quantity. -/
DefinitionDoc WithDim.val as "val" in "Physics"

/-- Nonnegative speed across unit choices; evaluating it yields a dimension-tagged measurement. -/
DefinitionDoc DimSpeed as "DimSpeed" in "Physics"

/-- One kilometre per hour, evaluated in a chosen unit system. -/
DefinitionDoc DimSpeed.oneKilometerPerHour as "oneKilometerPerHour" in "Physics"

/-- Metres, seconds, kilograms, coulombs and kelvins; speed values are in m/s. -/
DefinitionDoc LTMCTUnitChoices.SI as "SI" in "Physics"
