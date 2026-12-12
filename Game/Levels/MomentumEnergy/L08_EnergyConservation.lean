import Game.Metadata
import Game.Doc.MomentumEnergy
import Game.Levels.Acceleration.L08_NewtonBoss

open ClassicalMechanics

World "MomentumEnergy"
Level 8
Title "Boss: energy from the equation of motion"

namespace PhysicsGame

Introduction "A smooth free-particle trajectory obeys Newton's law at every instant. Prove that its kinetic energy has one value throughout the motion.

$$
ma(t)=0\\quad\\Longrightarrow\\quad E_k(t)=\\frac12 mv_0^2\\quad\\text{for smooth motion}.
$$

The Acceleration boss already established what this equation of motion implies about velocity. Combine that result with the kinetic-energy definition and the existence-proof technique from the preceding level.

The equation of motion and smoothness are explicit assumptions. An arbitrary trajectory does not come with a conservation law."

/-- Smooth free-particle dynamics conserves kinetic energy. -/
TheoremDoc PhysicsGame.free_particle_conserves_energy as "free_particle_conserves_energy" in "Momentum and energy"

/-- Smooth free-particle dynamics conserves kinetic energy. -/
Statement free_particle_conserves_energy (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) (hcont : ContDiff ℝ 2 q) :
    ∃ E : ℝ, ∀ t : Time, s.kineticEnergy q t = E := by
  Hint "What constant quantity does the Acceleration boss supply, and what energy value would it determine?"
  Hint (hidden := true) "Use `obtain ⟨v, hv⟩ := PhysicsGame.newtons_law_uniform_motion s q hLaw hcont`, then `use (1 / 2) * s.mass * v^2`, `intro t`, and `rw [FreeParticle.kineticEnergy, hv]`."
  obtain ⟨v, hv⟩ := PhysicsGame.newtons_law_uniform_motion s q hLaw hcont
  use (1 / 2) * s.mass * v^2
  intro t
  rw [FreeParticle.kineticEnergy, hv]

Conclusion "The equation of motion and smoothness imply zero acceleration, then constant velocity, then conserved kinetic energy. You have connected a physical law to a conservation result, using Physlib's existing definitions and theorem. This completes the current mechanics branch."


end PhysicsGame
