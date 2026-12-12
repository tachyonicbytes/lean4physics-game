import Game.Metadata
import Game.Doc.UniformMotion
import Game.Levels.UniformMotion.L05_AtRest
open ClassicalMechanics

World "UniformMotion"
Level 8
Title "Zero is a constant velocity"

namespace PhysicsGame

Introduction "A stationary object is a special case of constant velocity: its velocity is always zero.

$$
v(t)=0\\quad\\text{for every }t.
$$

The symbol `∃ v` asks you to provide a velocity that makes the rest of the statement true. Use `use 0` to choose zero. The remaining goal is an equality at every time.

Introduce an arbitrary time, then reuse the stationary-velocity result you proved earlier. This combines an existential witness (“there is a constant”) with a universal claim (“it works at every instant”)."

/-- Rest is uniform motion with velocity zero. -/
TheoremDoc PhysicsGame.rest_has_constant_velocity as "rest_has_constant_velocity" in "Uniform motion"

/-- Rest is uniform motion with velocity zero. -/
Statement rest_has_constant_velocity (s : FreeParticle) (x₀ : ℝ) :
    ∃ v : ℝ, ∀ t : Time, s.velocity (fun _ : Time => x₀) t = v := by
  Hint "Choose zero as the witness, introduce the arbitrary time, and reuse your stationary-velocity theorem."
  Hint (hidden := true) "Use `use 0`, `intro t`, then `exact PhysicsGame.stationary_velocity s x₀ t`."
  use 0
  intro t
  exact PhysicsGame.stationary_velocity s x₀ t

Conclusion "A constant need not be specified in advance: an existential statement can assert that such a value exists. Here you supplied it explicitly. We will meet similar statements when Physlib derives constant velocity from zero acceleration."

NewTactic use

end PhysicsGame
