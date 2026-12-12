import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 1
Title "Length has a dimension"

namespace PhysicsGame

Introduction "Welcome to the optional units and dimensions branch. These lessons explore how Physlib keeps track of physical dimensions; they are not required for the motion or thermal worlds.

A dimension records the kind of quantity we measure. Lengths might be measured in metres or kilometres; both have the same dimension.

Physlib calls the length dimension `Dimension.L𝓭`. The projection `.length` reads its length exponent. For length itself, that exponent is 1.

The library theorem `Dimension.L𝓭_length` says exactly this. Use `exact` to supply it as a proof. You can copy unfamiliar symbols from the goal or inventory."

/-- The length exponent of the length dimension is one. -/
TheoremDoc PhysicsGame.length_dimension as "length_dimension" in "Speed and motion"

/-- The length exponent of the length dimension is one. -/
Statement length_dimension : Dimension.L𝓭.length = 1 := by
  Hint "Use the inventory theorem: `exact Dimension.L𝓭_length`."
  exact Dimension.L𝓭_length

Conclusion "A dimension is different from a unit, and neither is a numerical measurement. We have identified the dimension of length without choosing a metre or a kilometre."

NewTheorem Dimension.L𝓭_length
NewDefinition Dimension Dimension.length Dimension.L𝓭

end PhysicsGame

