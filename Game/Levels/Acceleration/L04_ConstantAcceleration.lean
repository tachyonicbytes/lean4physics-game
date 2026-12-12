import Game.Metadata
import Game.Doc.Acceleration
import Game.Levels.Acceleration.L03_VelocityFunction

open ClassicalMechanics

World "Acceleration"
Level 4
Title "Differentiate velocity"

namespace PhysicsGame

Introduction "Instantaneous acceleration is the time derivative of instantaneous velocity. In the FreeParticle API there is no separate acceleration definition: we write `Time.deriv (s.velocity q) t` directly.

$$
\\frac{d}{dt}(v_0+at)=a.
$$

Use your previous result to replace the entire velocity function by its affine law. Then use the same derivative bridge and real affine certificate as in Uniform motion. This time their input is velocity, so the resulting slope a is acceleration.

The hypothesis describes the velocity of an existing trajectory. This level proves a consequence of that hypothesis; constructing a quadratic position function is a later exercise."

/-- Affine velocity has instantaneous acceleration a. -/
TheoremDoc PhysicsGame.affine_velocity_acceleration as "affine_velocity_acceleration" in "Acceleration"

/-- Affine velocity has instantaneous acceleration a. -/
Statement affine_velocity_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) (t : Time) :
    Time.deriv (s.velocity q) t = a := by
  Hint "Rewrite the velocity function using the previous exercise, then apply the derivative bridge."
  Hint (hidden := true) "Use `rw [PhysicsGame.affine_velocity_function s q v₀ a hvel]`, then `apply Time.deriv_eq_of_hasDerivAt` and `exact PhysicsGame.Calculus.affine_hasDerivAt v₀ a t.val`."
  rw [PhysicsGame.affine_velocity_function s q v₀ a hvel]
  apply Time.deriv_eq_of_hasDerivAt
  exact PhysicsGame.Calculus.affine_hasDerivAt v₀ a t.val

Conclusion "Acceleration is a at every chosen instant. For a linear velocity law, average and instantaneous acceleration agree, just as they did for velocity in uniform motion."



end PhysicsGame
