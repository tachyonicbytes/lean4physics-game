import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 3
Title "Energy of motion"

namespace PhysicsGame

Introduction "Kinetic energy is the energy associated with motion. For this classical particle, $E_k=\\frac12 mv^2$. The square makes velocity enter differently from the momentum formula.

$$
E_k=\\frac12 mv^2,\\qquad E_k=\\frac12\\cdot2\\cdot3^2=9\\ \\mathrm{J}.
$$

Physlib calls this quantity `s.kineticEnergy q t`. With mass in kilograms and velocity in metres per second, energy is in joules, written J.

Return to mass 2 kg and velocity 3 m/s. Rewrite with `FreeParticle.kineticEnergy`, insert the measurements, and check the arithmetic. In Lean, `v^2` means v squared."

/-- Mass two at velocity three gives kinetic energy nine. -/
TheoremDoc PhysicsGame.kinetic_energy_nine as "kinetic_energy_nine" in "Momentum and energy"

/-- Mass two at velocity three gives kinetic energy nine. -/
Statement kinetic_energy_nine (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = 3) :
    s.kineticEnergy q t = 9 := by
  Hint "Expose the kinetic-energy formula, insert the mass and velocity, then calculate."
  Hint (hidden := true) "Use `rw [FreeParticle.kineticEnergy, hmass, hvel]`, then `norm_num`."
  rw [FreeParticle.kineticEnergy, hmass, hvel]
  norm_num

Conclusion "The kinetic energy is 9 J. This quantity is different from the momentum, which was 6 kg m/s for the same mass and velocity."

NewDefinition ClassicalMechanics.FreeParticle.kineticEnergy

end PhysicsGame
