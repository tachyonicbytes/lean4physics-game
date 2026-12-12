import Game.Doc.UniformMotion

/-- `ContDiff ℝ 2 q`: q is twice continuously differentiable; this is not an equation of motion. -/
DefinitionDoc ContDiff as "ContDiff" in "Calculus"

/-- `velocity_const_of_zero_acc q hacc hcont` gives constant velocity from zero acceleration and `ContDiff ℝ 2 q`. -/
TheoremDoc ClassicalMechanics.FreeParticle.velocity_const_of_zero_acc as "velocity_const_of_zero_acc" in "Acceleration"

/-- `s.mass * Time.deriv (s.velocity q) t = 0`: the zero-force equation of motion, assumed separately. -/
DefinitionDoc ClassicalMechanics.FreeParticle.NewtonsSecondLaw as "NewtonsSecondLaw" in "Momentum and energy"

/-- `accel_zero s q hLaw` gives zero acceleration from `∀ t, s.NewtonsSecondLaw q t`, using positive mass. -/
TheoremDoc ClassicalMechanics.FreeParticle.accel_zero as "accel_zero" in "Acceleration"
