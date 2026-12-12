import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 1
Title "Mass times velocity"

namespace PhysicsGame

Introduction "Velocity describes motion. Momentum also takes the particle's mass into account: $p=mv$. At a fixed velocity, momentum is proportional to mass.

$$
p=mv,\\qquad p=2\\cdot3=6\\ \\mathrm{kg\\,m/s}.
$$

We continue in one dimension, using kilograms, metres and seconds. Physlib writes momentum as `s.linearMomentum q t`, where `s.mass` is the particle's fixed positive mass. Its unit here is kg m/s. The definition can be evaluated on any trajectory; conservation will need extra assumptions later.

A particle of mass 2 kg has velocity 3 m/s at the chosen instant. Find its momentum. Rewrite with `FreeParticle.linearMomentum`, insert the two measurements, then calculate."

/-- Mass two at velocity three gives momentum six. -/
TheoremDoc PhysicsGame.momentum_two_times_three as "momentum_two_times_three" in "Momentum and energy"

/-- Mass two at velocity three gives momentum six. -/
Statement momentum_two_times_three (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = 3) :
    s.linearMomentum q t = 6 := by
  Hint "Expose the momentum formula, then replace mass and velocity with their measured values."
  Hint (hidden := true) "Use `rw [FreeParticle.linearMomentum, hmass, hvel]`, then `norm_num`."
  rw [FreeParticle.linearMomentum, hmass, hvel]
  norm_num

Conclusion "The momentum is 6 kg m/s in the positive direction. Mass and velocity both enter the momentum formula."

NewDefinition ClassicalMechanics.FreeParticle.linearMomentum

end PhysicsGame
