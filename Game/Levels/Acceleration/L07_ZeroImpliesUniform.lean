import Game.Metadata
import Game.Doc.Acceleration

open ClassicalMechanics

World "Acceleration"
Level 7
Title "Zero acceleration implies constant velocity"

namespace PhysicsGame

Introduction "Can we go the other way? Physlib proves that a sufficiently smooth trajectory with zero acceleration everywhere has constant velocity.

$$
a(t)=0\\quad\\Longrightarrow\\quad v(t)=v_0\\quad\\text{for smooth motion}.
$$

The assumption `ContDiff ℝ 2 q` says that q has continuous derivatives through order two. This regularity matters: Lean's derivative operator is defined even for functions without a derivative. A bare equality involving that total operator cannot replace a smoothness assumption.

Use Physlib's `FreeParticle.velocity_const_of_zero_acc q hacc hcont`. Its statement uses `Time.deriv q` for velocity, which is exactly how `s.velocity q` is defined. Lean recognises this equality of definitions.

The conclusion says there exists a single real velocity v valid at every instant. It does not say that v is zero."

/-- Smooth zero-acceleration motion has constant velocity. -/
TheoremDoc PhysicsGame.zero_acceleration_constant_velocity as "zero_acceleration_constant_velocity" in "Acceleration"

/-- Smooth zero-acceleration motion has constant velocity. -/
Statement zero_acceleration_constant_velocity (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hacc : ∀ t : Time, Time.deriv (s.velocity q) t = 0)
    (hcont : ContDiff ℝ 2 q) :
    ∃ v : ℝ, ∀ t : Time, s.velocity q t = v := by
  Hint "Apply the library theorem to the trajectory, zero-acceleration hypothesis and smoothness hypothesis."
  Hint (hidden := true) "Use `exact FreeParticle.velocity_const_of_zero_acc q hacc hcont`."
  exact FreeParticle.velocity_const_of_zero_acc q hacc hcont

Conclusion "For smooth motion, zero acceleration everywhere forces velocity to be constant. Together with the preceding level, this completes our opening study of uniform motion and acceleration. The boss will ask you to combine this result with the free-particle equation of motion."

NewTheorem ClassicalMechanics.FreeParticle.velocity_const_of_zero_acc
NewDefinition ContDiff

end PhysicsGame
