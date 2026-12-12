import Game.Metadata
import Game.Doc.Acceleration

open ClassicalMechanics

World "Acceleration"
Level 6
Title "The free-particle equation of motion"

namespace PhysicsGame

Introduction "We can evaluate velocity and acceleration for a trajectory without yet asserting a physical law. Now require the motion to obey Newton's second law with zero net force:

$$m a(t)=0.$$

Physlib writes this condition as `s.NewtonsSecondLaw q t`. The hypothesis hLaw says it holds at every instant. Since the particle's mass is positive, Physlib can cancel it and conclude that acceleration is zero everywhere.

Use `FreeParticle.accel_zero s q hLaw`. Its conclusion uses `Time.deriv (Time.deriv q)`, which agrees with the displayed acceleration by the definition of velocity. The next lesson will explain the smoothness assumption needed to go from zero acceleration to constant velocity."

/-- The free-particle equation implies zero acceleration. -/
TheoremDoc PhysicsGame.free_particle_zero_acceleration as "free_particle_zero_acceleration" in "Acceleration"

/-- The free-particle equation implies zero acceleration. -/
Statement free_particle_zero_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) :
    ∀ t : Time, Time.deriv (s.velocity q) t = 0 := by
  Hint "Find the theorem connecting the free-particle equation of motion to zero acceleration."
  Hint (hidden := true) "Use `exact FreeParticle.accel_zero s q hLaw`."
  exact FreeParticle.accel_zero s q hLaw

Conclusion "Positive mass lets Physlib deduce zero acceleration from the zero-force equation of motion. The equation is an assumption about the trajectory, while positive mass is stored in the particle."

NewDefinition ClassicalMechanics.FreeParticle.NewtonsSecondLaw
NewTheorem ClassicalMechanics.FreeParticle.accel_zero

end PhysicsGame
