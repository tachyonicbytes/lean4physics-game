import Game.Metadata
import Game.Doc.MomentumEnergy

open ClassicalMechanics

World "MomentumEnergy"
Level 7
Title "Constant velocity, conserved momentum"

namespace PhysicsGame

Introduction "Conservation means that one value works at every instant. Suppose there exists a velocity that is constant throughout the motion. Its value has not yet been named.

$$
v(t)=v_0\\quad\\Longrightarrow\\quad p(t)=mv_0.
$$

Use `obtain ⟨v, hv⟩ := hvel` to open the existential hypothesis: v is the velocity it supplies, and hv proves that the velocity is v at every instant. This tactic lets you use a value whose existence has been proved without choosing its numerical value yourself.

The goal `∃ p, ∀ t, s.linearMomentum q t = p` asks for a single conserved momentum. Supply `s.mass * v` with `use`, choose an arbitrary instant with `intro t`, then rewrite the definition and hv. The same way of opening an existence result will help in the boss."

/-- Constant velocity conserves momentum. -/
TheoremDoc PhysicsGame.constant_velocity_conserves_momentum as "constant_velocity_conserves_momentum" in "Momentum and energy"

/-- Constant velocity conserves momentum. -/
Statement constant_velocity_conserves_momentum (s : FreeParticle)
    (q : FreeParticle.Trajectory) (hvel : ∃ v : ℝ, ∀ t, s.velocity q t = v) :
    ∃ p : ℝ, ∀ t : Time, s.linearMomentum q t = p := by
  Hint "Choose mass times the constant velocity as your conserved value, then prove it works at an arbitrary instant."
  Hint (hidden := true) "Use `obtain ⟨v, hv⟩ := hvel`, then `use s.mass * v`, `intro t`, and `rw [FreeParticle.linearMomentum, hv]`."
  obtain ⟨v, hv⟩ := hvel
  use s.mass * v
  intro t
  rw [FreeParticle.linearMomentum, hv]

Conclusion "You exhibited a single momentum value that works throughout the motion. The placement of the existential before the universal matters: the conserved value cannot depend on the instant."

NewTactic obtain

end PhysicsGame
