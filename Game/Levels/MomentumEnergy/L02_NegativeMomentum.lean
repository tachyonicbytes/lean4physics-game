import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 2
Title "Momentum has a direction"

namespace PhysicsGame

Introduction "In one dimension, momentum is signed just like velocity. Since the particle's mass is positive, momentum points in the same direction as velocity.

$$
p=2\\cdot(-3)=-6\\ \\mathrm{kg\\,m/s}.
$$

This time the mass is 2 kg and the velocity is -3 m/s. The minus sign means motion in the negative coordinate direction. Calculate the signed momentum using the same Physlib definition."

/-- Mass two at velocity minus three gives momentum minus six. -/
TheoremDoc PhysicsGame.negative_velocity_momentum as "negative_velocity_momentum" in "Momentum and energy"

/-- Mass two at velocity minus three gives momentum minus six. -/
Statement negative_velocity_momentum (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = -3) :
    s.linearMomentum q t = -6 := by
  Hint "Use p = m v again, keeping the minus sign in the velocity measurement."
  Hint (hidden := true) "Use `rw [FreeParticle.linearMomentum, hmass, hvel]`, then `norm_num`."
  rw [FreeParticle.linearMomentum, hmass, hvel]
  norm_num

Conclusion "The momentum is -6 kg m/s. Its magnitude is 6, and its sign records the direction of motion. A negative momentum does not mean a negative mass."

end PhysicsGame
