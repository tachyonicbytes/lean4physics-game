import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 6
Title "Double velocity, four times the energy"

namespace PhysicsGame

Introduction "Use the same comparison, `v₂ = 2 * v₁`, but now consider kinetic energy.

$$
v_2=2v_1\\quad\\Longrightarrow\\quad E_{k,2}=4E_{k,1}.
$$

Velocity is squared in $E_k=\\frac12 mv^2$. Consequently the factor two is also squared, giving four times the energy at the same mass.

Expand both energy expressions, substitute the velocity relation and prove the algebraic identity. As before, this compares possible states rather than describing the process of accelerating between them."

/-- Doubling velocity quadruples kinetic energy at fixed mass. -/
TheoremDoc PhysicsGame.double_velocity_quadruple_energy as "double_velocity_quadruple_energy" in "Momentum and energy"

/-- Doubling velocity quadruples kinetic energy at fixed mass. -/
Statement double_velocity_quadruple_energy (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hdouble : s.velocity q₂ t = 2 * s.velocity q₁ t) :
    s.kineticEnergy q₂ t = 4 * s.kineticEnergy q₁ t := by
  Hint "Expand the two kinetic energies and substitute hdouble. The square is why the factor becomes four."
  Hint (hidden := true) "Use `rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hdouble]`, then `ring`."
  rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hdouble]
  ring

Conclusion "Doubling velocity doubles momentum but quadruples kinetic energy. The different dependence on velocity is a useful distinction between the two quantities."

end PhysicsGame
