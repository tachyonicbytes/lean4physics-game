import Game.Metadata
import Game.Doc.Acceleration
import Game.Levels.Acceleration.L06_NewtonsLaw
import Game.Levels.Acceleration.L07_ZeroImpliesUniform

open ClassicalMechanics

World "Acceleration"
Level 8
Title "Boss: Newton's law gives uniform motion"

namespace PhysicsGame

Introduction "A free particle obeys the zero-force equation of motion at every instant, and its trajectory is twice continuously differentiable. Prove that one velocity describes its entire motion.

The conclusion is that some constant $v_0$ satisfies $v(t)=v_0$ for every t. That constant need not be zero: a free particle can keep moving.

Combine the two preceding results. The particle supplies positive mass, hLaw supplies the equation of motion, and hcont supplies smoothness. No additional physical assumption is needed."

/-- Smooth free-particle dynamics gives constant velocity. -/
TheoremDoc PhysicsGame.newtons_law_uniform_motion as "newtons_law_uniform_motion" in "Acceleration"

/-- Smooth free-particle dynamics gives constant velocity. -/
Statement newtons_law_uniform_motion (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) (hcont : ContDiff ℝ 2 q) :
    ∃ v : ℝ, ∀ t : Time, s.velocity q t = v := by
  Hint "Connect the equation of motion to zero acceleration, and zero acceleration to constant velocity."
  Hint (hidden := true) "Start with `apply PhysicsGame.zero_acceleration_constant_velocity s q`. In the first `·` goal use `exact PhysicsGame.free_particle_zero_acceleration s q hLaw`; in the second use `exact hcont`."
  apply PhysicsGame.zero_acceleration_constant_velocity s q
  · exact PhysicsGame.free_particle_zero_acceleration s q hLaw
  · exact hcont

Conclusion "You have derived uniform motion from the free-particle equation of motion, keeping the positive-mass and smoothness conditions visible. Momentum and kinetic energy will use this result to establish conservation."

end PhysicsGame
