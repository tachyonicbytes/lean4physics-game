import Game.Doc.Acceleration

/-- `s.linearMomentum q t = s.mass * s.velocity q t`; signed momentum, in kg m/s. -/
DefinitionDoc ClassicalMechanics.FreeParticle.linearMomentum as "linearMomentum" in "Momentum and energy"

/-- `s.kineticEnergy q t = (1 / 2) * s.mass * (s.velocity q t)^2`; nonnegative energy, in joules. -/
DefinitionDoc ClassicalMechanics.FreeParticle.kineticEnergy as "kineticEnergy" in "Momentum and energy"

/-- `kineticEnergy_conserved s q hLaw hcont` gives constant energy from the free-particle equation and `ContDiff ℝ 2 q`. -/
TheoremDoc ClassicalMechanics.FreeParticle.kineticEnergy_conserved as "kineticEnergy_conserved" in "Momentum and energy"
