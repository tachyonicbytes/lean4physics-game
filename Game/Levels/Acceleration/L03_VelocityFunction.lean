import Game.Metadata
import Game.Doc.Acceleration

open ClassicalMechanics

World "Acceleration"
Level 3
Title "From values to a function"

namespace PhysicsGame

Introduction "To differentiate a velocity law, it helps to write equality of entire functions. The hypothesis gives equality at every instant; the goal equates the velocity function with the affine function itself.

$$
v(t)=v_0+at.
$$

The tactic `funext u` proves two functions equal by choosing an arbitrary input u and asking you to prove their outputs equal. The remaining goal is exactly hvel at that instant.

This step lets later rewrites replace a whole function inside Time.deriv."

/-- A pointwise velocity law determines the velocity function. -/
TheoremDoc PhysicsGame.affine_velocity_function as "affine_velocity_function" in "Acceleration"

/-- A pointwise velocity law determines the velocity function. -/
Statement affine_velocity_function (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) :
    s.velocity q = (fun u : Time => v₀ + a * u.val) := by
  Hint "Use function extensionality, then specialise the velocity hypothesis."
  Hint (hidden := true) "Use `funext u`, then `exact hvel u`."
  funext u
  exact hvel u

Conclusion "Equality at every instant gives equality of the functions. You can now rewrite this velocity law even when the function appears inside a derivative."

NewTactic funext

end PhysicsGame
