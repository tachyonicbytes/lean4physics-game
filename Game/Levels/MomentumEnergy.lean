import Game.Metadata
import Game.Doc.MomentumEnergy
import Game.Levels.Acceleration


open ClassicalMechanics
namespace PhysicsGame


World "MomentumEnergy"
Title "Momentum and kinetic energy"
Introduction "How do mass and velocity determine momentum and kinetic energy? Calculate both, compare the effects of reversing or doubling velocity, then prove conservation statements.

Continue here after Acceleration. We use Physlib's one-dimensional free-particle model, with kilograms, metres and seconds throughout. The final level explicitly assumes the free-particle equation of motion and the smoothness needed for its conservation theorem."

Level 1
Title "Mass times velocity"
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


Level 2
Title "Momentum has a direction"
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


Level 3
Title "Energy of motion"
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


Level 4
Title "Reverse direction, keep the energy"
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

Level 5
Title "Double velocity, double momentum"
Introduction "Keep the mass fixed and compare two trajectories whose velocities at an instant satisfy `v₂ = 2 * v₁`.

$$
v_2=2v_1\\quad\\Longrightarrow\\quad p_2=2p_1.
$$

Momentum is proportional to velocity. Prove that the second momentum is twice the first, for any values satisfying the hypothesis. This includes negative velocities and zero.

Expand both momentum expressions, insert `hdouble`, and use `ring` to rearrange the products. No numerical measurements are needed."

/-- Doubling velocity doubles momentum at fixed mass. -/
TheoremDoc PhysicsGame.double_velocity_double_momentum as "double_velocity_double_momentum" in "Momentum and energy"

/-- Doubling velocity doubles momentum at fixed mass. -/
Statement double_velocity_double_momentum (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hdouble : s.velocity q₂ t = 2 * s.velocity q₁ t) :
    s.linearMomentum q₂ t = 2 * s.linearMomentum q₁ t := by
  Hint "Replace both momenta by mass times velocity, then use the doubling hypothesis."
  Hint (hidden := true) "Use `rw [FreeParticle.linearMomentum, FreeParticle.linearMomentum, hdouble]`, then `ring`."
  rw [FreeParticle.linearMomentum, FreeParticle.linearMomentum, hdouble]
  ring

Conclusion "At fixed mass, multiplying velocity by two multiplies momentum by two. This follows directly from $p=mv$."


Level 6
Title "Double velocity, four times the energy"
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


Level 7
Title "Constant velocity, conserved momentum"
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


Level 8
Title "Boss: energy from the equation of motion"
Introduction "A smooth free-particle trajectory obeys Newton's law at every instant. Prove that its kinetic energy has one value throughout the motion.

$$
ma(t)=0\\quad\\Longrightarrow\\quad E_k(t)=\\frac12 mv_0^2\\quad\\text{for smooth motion}.
$$

The Acceleration boss already established what this equation of motion implies about velocity. Combine that result with the kinetic-energy definition and the existence-proof technique from the preceding level.

The equation of motion and smoothness are explicit assumptions. An arbitrary trajectory does not come with a conservation law."

/-- Smooth free-particle dynamics conserves kinetic energy. -/
TheoremDoc PhysicsGame.free_particle_conserves_energy as "free_particle_conserves_energy" in "Momentum and energy"

/-- Smooth free-particle dynamics conserves kinetic energy. -/
Statement free_particle_conserves_energy (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) (hcont : ContDiff ℝ 2 q) :
    ∃ E : ℝ, ∀ t : Time, s.kineticEnergy q t = E := by
  Hint "What constant quantity does the Acceleration boss supply, and what energy value would it determine?"
  Hint (hidden := true) "Use `obtain ⟨v, hv⟩ := PhysicsGame.newtons_law_uniform_motion s q hLaw hcont`, then `use (1 / 2) * s.mass * v^2`, `intro t`, and `rw [FreeParticle.kineticEnergy, hv]`."
  obtain ⟨v, hv⟩ := PhysicsGame.newtons_law_uniform_motion s q hLaw hcont
  use (1 / 2) * s.mass * v^2
  intro t
  rw [FreeParticle.kineticEnergy, hv]

Conclusion "The equation of motion and smoothness imply zero acceleration, then constant velocity, then conserved kinetic energy. You have connected a physical law to a conservation result, using Physlib's existing definitions and theorem. This completes the current mechanics branch."


end PhysicsGame
