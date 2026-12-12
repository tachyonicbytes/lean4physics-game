import Game.Metadata
import Game.Doc.UniformMotion

open ClassicalMechanics

World "UniformMotion"
Level 6
Title "A straight line has constant slope"

namespace PhysicsGame

Introduction "The graph of `x₀ + v * t.val` is a straight line. Its slope is v, so we expect the instantaneous velocity to be v at any chosen instant.

$$
x(t)=x_0+vt\\quad\\Longrightarrow\\quad \\frac{dx}{dt}=v.
$$

We supply one mathematical calculus fact: `PhysicsGame.Calculus.affine_hasDerivAt x₀ v τ` proves that the real function `fun σ : ℝ => x₀ + v * σ` has derivative v at coordinate τ. The proposition `HasDerivAt f v τ` is a certificate that this derivative exists and equals v. You do not need to develop calculus from limits here.

First expose `Time.deriv` using `change`, as in the previous level. Physlib's bridge `Time.deriv_eq_of_hasDerivAt` turns a real-coordinate derivative certificate into a time derivative.

The tactic `apply` works backwards: match the bridge's conclusion to the goal, then prove its remaining assumption. Finish by supplying the affine derivative certificate at `t.val`."

/-- Affine velocity equals the slope. -/
TheoremDoc PhysicsGame.linear_velocity_at as "linear_velocity_at" in "Uniform motion"

/-- Affine velocity equals the slope. -/
Statement linear_velocity_at (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  Hint "Expose Time.deriv, apply the bridge theorem, then supply the real affine derivative at t.val."
  Hint (hidden := true) "Start with `change Time.deriv (fun u : Time => x₀ + v * u.val) t = v`, then `apply Time.deriv_eq_of_hasDerivAt`."
  change Time.deriv (fun u : Time => x₀ + v * u.val) t = v
  apply Time.deriv_eq_of_hasDerivAt
  Hint "The remaining goal is a HasDerivAt certificate about a real affine function."
  Hint (hidden := true) "Use `exact PhysicsGame.Calculus.affine_hasDerivAt x₀ v t.val`."
  exact PhysicsGame.Calculus.affine_hasDerivAt x₀ v t.val

Conclusion "Physlib's instantaneous velocity agrees with the coefficient v. The supplied calculus fact certifies the derivative of a real straight line; the bridge connects that fact to the library's Time and velocity APIs."

NewTheorem Time.deriv_eq_of_hasDerivAt PhysicsGame.Calculus.affine_hasDerivAt
NewDefinition HasDerivAt

end PhysicsGame
