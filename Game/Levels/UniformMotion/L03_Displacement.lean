import Game.Metadata
import Game.Doc.UniformMotion

open ClassicalMechanics

World "UniformMotion"
Level 3
Title "The origin cancels"

namespace PhysicsGame

Introduction "Write the general straight-line motion law as `q t = x₀ + v * t.val`. The real number `x₀` is the position at time coordinate zero; `v` may be positive, zero or negative.

$$
\\Delta x=x(t_2)-x(t_1)=v(t_2-t_1).
$$

Subtract the positions at two instants. Show that the initial position cancels, leaving the coefficient `v` multiplied by the signed elapsed time.

First use `hpos` to rewrite both positions. The new tactic `ring` checks polynomial algebra over real numbers, including expanding brackets and cancelling matching terms. It is useful when the arithmetic contains variables rather than just numbers."

/-- Affine displacement equals velocity times elapsed time. -/
TheoremDoc PhysicsGame.affine_displacement as "affine_displacement" in "Uniform motion"

/-- Affine displacement equals velocity times elapsed time. -/
Statement affine_displacement (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time) :
    q t₂ - q t₁ = v * (t₂.val - t₁.val) := by
  Hint "Replace both position values using hpos. The remaining goal is a polynomial identity."
  Hint (hidden := true) "Use `rw [hpos, hpos]`, then `ring`."
  rw [hpos, hpos]
  ring

Conclusion "Changing the chosen position origin changes x₀ but not this displacement. The law gives displacement = v × elapsed time, for any two instants."

NewTactic ring

end PhysicsGame
