import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 4
Title "Reverse direction, keep the energy"

namespace PhysicsGame

Introduction "Compare two possible trajectories for the same particle. At the chosen instant their velocities are opposites: `hreverse` says the second velocity is minus the first.

$$
v_2=-v_1\\quad\\Longrightarrow\\quad E_{k,2}=E_{k,1}.
$$

Their kinetic energies are equal because squaring removes the sign. This compares two states; it does not claim that reversing a moving particle requires no interaction.

Rewrite both kinetic-energy expressions using the definition twice, then use the velocity relation. The tactic `ring` checks the remaining algebra, including the square of a negative number."

/-- Opposite velocities give equal kinetic energies. -/
TheoremDoc PhysicsGame.reversing_velocity_same_energy as "reversing_velocity_same_energy" in "Momentum and energy"

/-- Opposite velocities give equal kinetic energies. -/
Statement reversing_velocity_same_energy (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hreverse : s.velocity q₂ t = -s.velocity q₁ t) :
    s.kineticEnergy q₂ t = s.kineticEnergy q₁ t := by
  Hint "Expand each energy expression, substitute the opposite velocity, then check the polynomial identity."
  Hint (hidden := true) "Use `rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hreverse]`, then `ring`."
  rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hreverse]
  ring

Conclusion "Opposite velocities have the same square and therefore the same kinetic energy. Momentum distinguishes these directions; kinetic energy does not."

end PhysicsGame
