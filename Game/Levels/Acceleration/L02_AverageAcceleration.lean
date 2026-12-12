import Game.Metadata
import Game.Doc.Acceleration

open ClassicalMechanics

World "Acceleration"
Level 2
Title "A linear velocity law"

namespace PhysicsGame

Introduction "Suppose the instantaneous velocity of a trajectory is v₀ + a * t.val at every instant. The coefficient a is the slope of its velocity graph.

$$
v(t)=v_0+at\\quad\\Longrightarrow\\quad \\bar a=a.
$$

Prove that every interval with nonzero elapsed time has average acceleration a. First rewrite both velocities using hvel. Then establish the numerator identity with a local fact.

The tactic `have h : P := by` opens a proof of P, then makes the result available as h in the original goal. Indent its proof. Here `ring` proves the change-in-velocity identity; the cancellation theorem finishes the quotient."

/-- Affine velocity has average acceleration a. -/
TheoremDoc PhysicsGame.affine_average_acceleration as "affine_average_acceleration" in "Acceleration"

/-- Affine velocity has average acceleration a. -/
Statement affine_average_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val)
    (t₁ t₂ : Time) (hΔ : t₂.val - t₁.val ≠ 0) :
    (s.velocity q t₂ - s.velocity q t₁) / (t₂.val - t₁.val) = a := by
  Hint "Rewrite the velocity law, use ring for the numerator, and cancel the nonzero elapsed time."
  Hint (hidden := true) "After `rw [hvel, hvel]`, write `have h : (v₀ + a * t₂.val) - (v₀ + a * t₁.val) = a * (t₂.val - t₁.val) := by` with an indented `ring`. Then use `rw [h]` and `exact mul_div_cancel_right₀ a hΔ`."
  rw [hvel, hvel]
  have h : (v₀ + a * t₂.val) - (v₀ + a * t₁.val) = a * (t₂.val - t₁.val) := by
    ring
  rw [h]
  exact mul_div_cancel_right₀ a hΔ

Conclusion "The velocity intercept cancels. Average acceleration depends on the slope a, not the chosen initial velocity or time origin."

NewTactic «have»

end PhysicsGame
