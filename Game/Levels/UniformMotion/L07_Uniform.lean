import Game.Metadata
import Game.Doc.UniformMotion
import Game.Levels.UniformMotion.L06_LinearVelocity
open ClassicalMechanics

World "UniformMotion"
Level 7
Title "At every instant"

namespace PhysicsGame

Introduction "Uniform motion means that velocity is constant throughout the motion, not merely that one interval has a particular average.

$$
v(t)=v\\quad\\text{for every }t.
$$

The goal now begins `∀ t : Time`: the statement must hold at every instant. Use `intro t` to choose an arbitrary instant and leave the velocity equality as your goal. Then reuse your previous theorem `PhysicsGame.linear_velocity_at` at that instant.

Because t is arbitrary, this proves the statement for every instant; checking just a few numerical times would not suffice."

/-- Affine velocity is constant. -/
TheoremDoc PhysicsGame.linear_velocity_everywhere as "linear_velocity_everywhere" in "Uniform motion"

/-- Affine velocity is constant. -/
Statement linear_velocity_everywhere (s : FreeParticle) (x₀ v : ℝ) :
    ∀ t : Time, s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  Hint "Introduce an arbitrary time, then apply your single-instant result."
  Hint (hidden := true) "Use `intro t`, then `exact PhysicsGame.linear_velocity_at s x₀ v t`."
  intro t
  exact PhysicsGame.linear_velocity_at s x₀ v t

Conclusion "You have proved constant velocity at every instant. Uniform motion can have positive, negative or zero velocity; “constant” does not mean “positive”."

NewTactic intro

end PhysicsGame
