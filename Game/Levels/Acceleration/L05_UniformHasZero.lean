import Game.Metadata
import Game.Doc.Acceleration
import Game.Levels.UniformMotion.L06_LinearVelocity

open ClassicalMechanics

World "Acceleration"
Level 5
Title "Uniform motion has zero acceleration"

namespace PhysicsGame

Introduction "Return to the position law x₀ + v * t.val. You already proved that its velocity is v at every instant. Show that its acceleration is zero.

$$
v(t)=v\\quad\\Longrightarrow\\quad a(t)=0.
$$

First use `have` and `funext` to name an equality hv between the entire velocity function and the constant function `fun _ : Time => v`. Prove its pointwise goal using `PhysicsGame.linear_velocity_at` from Uniform motion.

Rewrite with hv, then apply Physlib's constant derivative theorem. A nonzero constant velocity still gives zero acceleration: the particle need not be at rest."

/-- Uniform motion has zero acceleration. -/
TheoremDoc PhysicsGame.uniform_motion_zero_acceleration as "uniform_motion_zero_acceleration" in "Acceleration"

/-- Uniform motion has zero acceleration. -/
Statement uniform_motion_zero_acceleration (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    Time.deriv (s.velocity (fun u : Time => x₀ + v * u.val)) t = 0 := by
  Hint "Name a function equality for the constant velocity, rewrite it, then differentiate the constant."
  Hint (hidden := true) "Write `have hv : s.velocity (fun u : Time => x₀ + v * u.val) = (fun _ : Time => v) := by`, followed by indented `funext u` and `exact PhysicsGame.linear_velocity_at s x₀ v u`. Finish with `rw [hv]` and `exact Time.deriv_const v`."
  have hv : s.velocity (fun u : Time => x₀ + v * u.val) = (fun _ : Time => v) := by
    funext u
    exact PhysicsGame.linear_velocity_at s x₀ v u
  rw [hv]
  exact Time.deriv_const v

Conclusion "Every affine position law has zero acceleration, regardless of its position origin or constant velocity. Acceleration measures change in velocity."



end PhysicsGame
