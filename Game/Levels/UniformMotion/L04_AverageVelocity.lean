import Game.Metadata
import Game.Doc.UniformMotion
import Game.Levels.UniformMotion.L03_Displacement
open ClassicalMechanics

World "UniformMotion"
Level 4
Title "The same average on every interval"

namespace PhysicsGame

Introduction "Average signed velocity is displacement divided by elapsed time. `exact theoremName arguments` uses a theorem to finish a goal. The previous level proved the displacement formula for the motion law `q t = x₀ + v * t.val`.

$$
\\bar v=\\frac{x(t_2)-x(t_1)}{t_2-t_1}=v,\\qquad t_2\\ne t_1.
$$

We will prove this in two steps. The tactic `apply` works backwards from a theorem to its assumptions. Use `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))` to choose a middle expression. This creates two equality goals. Start each proof with an indented `·` bullet; Lean shows which goal you are working on.

Reuse your result, `PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂`, to replace the numerator. Then cancel the elapsed time using the inventory theorem `mul_div_cancel_right₀`.

A forward physical interval has positive elapsed time. For this cancellation, the weaker assumption `htime` that it is nonzero is enough. An interval of zero duration cannot determine an average velocity."

/-- Every nonzero interval has average velocity v. -/
TheoremDoc PhysicsGame.affine_average_velocity as "affine_average_velocity" in "Uniform motion"

/-- Every nonzero interval has average velocity v. -/
Statement affine_average_velocity (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time)
    (htime : t₂.val - t₁.val ≠ 0) :
    (q t₂ - q t₁) / (t₂.val - t₁.val) = v := by
  Hint "Choose the displayed middle quotient with Eq.trans. Solve the displacement rewrite and cancellation as two separate goals."
  Hint (hidden := true) "Start with `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))`. Use a `·` bullet for each remaining goal."
  apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))
  ·
    Hint "First connect the original quotient to the middle expression by rewriting its displacement."
    Hint (hidden := true) "Use `rw [PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂]`."
    rw [PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂]
  ·
    Hint "Now cancel the nonzero elapsed time in the middle expression."
    Hint (hidden := true) "Use `exact mul_div_cancel_right₀ v htime`."
    exact mul_div_cancel_right₀ v htime

Conclusion "Every nonzero interval has the same average signed velocity v. Next we connect this interval calculation to instantaneous velocity."

NewTactic apply
NewTheorem mul_div_cancel_right₀ Eq.trans

end PhysicsGame
