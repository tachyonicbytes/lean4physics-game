import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

World "SpeedAndMotion"
Level 9
Title "Where did you finish?"

namespace PhysicsGame

Introduction "Choose an origin and a positive direction along a straight track. Represent position coordinates as tagged lengths in the same unit system.

Displacement is final position minus initial position. It can be negative, unlike distance travelled.

Use `WithDim.val_sub` to show how subtraction acts on the coordinate values. Check the order of its two arguments."

/-- Subtracting tagged positions subtracts their coordinate values. -/
TheoremDoc PhysicsGame.displacement_value as "displacement_value" in "Speed and motion"

/-- Subtracting tagged positions subtracts their coordinate values. -/
Statement displacement_value (start finish : WithDim Dimension.L𝓭 ℝ) :
    (finish - start).val = finish.val - start.val := by
  Hint "Keep the arguments in subtraction order: `exact WithDim.val_sub finish start`."
  exact WithDim.val_sub finish start

Conclusion "Distance travelled counts the whole path. Displacement only compares the endpoints. On a round trip, displacement is zero even when distance travelled is positive."

NewTheorem WithDim.val_sub

end PhysicsGame
