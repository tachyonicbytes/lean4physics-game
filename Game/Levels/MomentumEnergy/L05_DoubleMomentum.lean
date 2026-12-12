import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 5
Title "Double velocity, double momentum"

namespace PhysicsGame

Introduction "Keep the mass fixed and compare two trajectories whose velocities at an instant satisfy `v₂ = 2 * v₁`.

$$
v_2=2v_1\\quad\\Longrightarrow\\quad p_2=2p_1.
$$

Momentum is proportional to velocity. Prove that the second momentum is twice the first, for any values satisfying the hypothesis. This includes negative velocities and zero.

Expand both momentum expressions, insert `hdouble`, and use `ring` to rearrange the products. No numerical measurements are needed."

/-- Doubling velocity doubles momentum at fixed mass. -/
TheoremDoc PhysicsGame.double_velocity_double_momentum as "double_velocity_double_momentum" in "Momentum and energy"

/-- Doubling velocity doubles momentum at fixed mass. -/
Statement double_velocity_double_momentum (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hdouble : s.velocity q₂ t = 2 * s.velocity q₁ t) :
    s.linearMomentum q₂ t = 2 * s.linearMomentum q₁ t := by
  Hint "Replace both momenta by mass times velocity, then use the doubling hypothesis."
  Hint (hidden := true) "Use `rw [FreeParticle.linearMomentum, FreeParticle.linearMomentum, hdouble]`, then `ring`."
  rw [FreeParticle.linearMomentum, FreeParticle.linearMomentum, hdouble]
  ring

Conclusion "At fixed mass, multiplying velocity by two multiplies momentum by two. This follows directly from $p=mv$."

end PhysicsGame
