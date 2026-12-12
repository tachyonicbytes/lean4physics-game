# Momentum and kinetic energy — student walkthrough

This reading preview is generated from the authored Lean levels. It includes
all lesson text, goals, hints and new inventory. Hints appear at their
corresponding proof stages in the game. This document is not a proof checker.

`open ClassicalMechanics` is active, so `FreeParticle` refers to Physlib’s `ClassicalMechanics.FreeParticle`.

## 1. Mass times velocity

Velocity describes motion. Momentum also takes the particle's mass into account: $p=mv$. At a fixed velocity, momentum is proportional to mass.

$$
p=mv,\qquad p=2\cdot3=6\ \mathrm{kg\,m/s}.
$$

We continue in one dimension, using kilograms, metres and seconds. Physlib writes momentum as `s.linearMomentum q t`, where `s.mass` is the particle's fixed positive mass. Its unit here is kg m/s. The definition can be evaluated on any trajectory; conservation will need extra assumptions later.

A particle of mass 2 kg has velocity 3 m/s at the chosen instant. Find its momentum. Rewrite with `FreeParticle.linearMomentum`, insert the two measurements, then calculate.

```lean
Statement momentum_two_times_three (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = 3) :
    s.linearMomentum q t = 6 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expose the momentum formula, then replace mass and velocity with their measured values.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.linearMomentum, hmass, hvel]`, then `norm_num`.

</details>

**After completing the level:** The momentum is 6 kg m/s in the positive direction. Mass and velocity both enter the momentum formula.

```lean
NewDefinition ClassicalMechanics.FreeParticle.linearMomentum
```

## 2. Momentum has a direction

In one dimension, momentum is signed just like velocity. Since the particle's mass is positive, momentum points in the same direction as velocity.

$$
p=2\cdot(-3)=-6\ \mathrm{kg\,m/s}.
$$

This time the mass is 2 kg and the velocity is -3 m/s. The minus sign means motion in the negative coordinate direction. Calculate the signed momentum using the same Physlib definition.

```lean
Statement negative_velocity_momentum (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = -3) :
    s.linearMomentum q t = -6 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use p = m v again, keeping the minus sign in the velocity measurement.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.linearMomentum, hmass, hvel]`, then `norm_num`.

</details>

**After completing the level:** The momentum is -6 kg m/s. Its magnitude is 6, and its sign records the direction of motion. A negative momentum does not mean a negative mass.

## 3. Energy of motion

Kinetic energy is the energy associated with motion. For this classical particle, $E_k=\frac12 mv^2$. The square makes velocity enter differently from the momentum formula.

$$
E_k=\frac12 mv^2,\qquad E_k=\frac12\cdot2\cdot3^2=9\ \mathrm{J}.
$$

Physlib calls this quantity `s.kineticEnergy q t`. With mass in kilograms and velocity in metres per second, energy is in joules, written J.

Return to mass 2 kg and velocity 3 m/s. Rewrite with `FreeParticle.kineticEnergy`, insert the measurements, and check the arithmetic. In Lean, `v^2` means v squared.

```lean
Statement kinetic_energy_nine (s : FreeParticle) (q : FreeParticle.Trajectory) (t : Time)
    (hmass : s.mass = 2) (hvel : s.velocity q t = 3) :
    s.kineticEnergy q t = 9 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expose the kinetic-energy formula, insert the mass and velocity, then calculate.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.kineticEnergy, hmass, hvel]`, then `norm_num`.

</details>

**After completing the level:** The kinetic energy is 9 J. This quantity is different from the momentum, which was 6 kg m/s for the same mass and velocity.

```lean
NewDefinition ClassicalMechanics.FreeParticle.kineticEnergy
```

## 4. Reverse direction, keep the energy

Compare two possible trajectories for the same particle. At the chosen instant their velocities are opposites: `hreverse` says the second velocity is minus the first.

$$
v_2=-v_1\quad\Longrightarrow\quad E_{k,2}=E_{k,1}.
$$

Their kinetic energies are equal because squaring removes the sign. This compares two states; it does not claim that reversing a moving particle requires no interaction.

Rewrite both kinetic-energy expressions using the definition twice, then use the velocity relation. The tactic `ring` checks the remaining algebra, including the square of a negative number.

```lean
Statement reversing_velocity_same_energy (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hreverse : s.velocity q₂ t = -s.velocity q₁ t) :
    s.kineticEnergy q₂ t = s.kineticEnergy q₁ t := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expand each energy expression, substitute the opposite velocity, then check the polynomial identity.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hreverse]`, then `ring`.

</details>

**After completing the level:** Opposite velocities have the same square and therefore the same kinetic energy. Momentum distinguishes these directions; kinetic energy does not.

## 5. Double velocity, double momentum

Keep the mass fixed and compare two trajectories whose velocities at an instant satisfy `v₂ = 2 * v₁`.

$$
v_2=2v_1\quad\Longrightarrow\quad p_2=2p_1.
$$

Momentum is proportional to velocity. Prove that the second momentum is twice the first, for any values satisfying the hypothesis. This includes negative velocities and zero.

Expand both momentum expressions, insert `hdouble`, and use `ring` to rearrange the products. No numerical measurements are needed.

```lean
Statement double_velocity_double_momentum (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hdouble : s.velocity q₂ t = 2 * s.velocity q₁ t) :
    s.linearMomentum q₂ t = 2 * s.linearMomentum q₁ t := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Replace both momenta by mass times velocity, then use the doubling hypothesis.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.linearMomentum, FreeParticle.linearMomentum, hdouble]`, then `ring`.

</details>

**After completing the level:** At fixed mass, multiplying velocity by two multiplies momentum by two. This follows directly from $p=mv$.

## 6. Double velocity, four times the energy

Use the same comparison, `v₂ = 2 * v₁`, but now consider kinetic energy.

$$
v_2=2v_1\quad\Longrightarrow\quad E_{k,2}=4E_{k,1}.
$$

Velocity is squared in $E_k=\frac12 mv^2$. Consequently the factor two is also squared, giving four times the energy at the same mass.

Expand both energy expressions, substitute the velocity relation and prove the algebraic identity. As before, this compares possible states rather than describing the process of accelerating between them.

```lean
Statement double_velocity_quadruple_energy (s : FreeParticle)
    (q₁ q₂ : FreeParticle.Trajectory) (t : Time)
    (hdouble : s.velocity q₂ t = 2 * s.velocity q₁ t) :
    s.kineticEnergy q₂ t = 4 * s.kineticEnergy q₁ t := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expand the two kinetic energies and substitute hdouble. The square is why the factor becomes four.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [FreeParticle.kineticEnergy, FreeParticle.kineticEnergy, hdouble]`, then `ring`.

</details>

**After completing the level:** Doubling velocity doubles momentum but quadruples kinetic energy. The different dependence on velocity is a useful distinction between the two quantities.

## 7. Constant velocity, conserved momentum

Conservation means that one value works at every instant. Suppose there exists a velocity that is constant throughout the motion. Its value has not yet been named.

$$
v(t)=v_0\quad\Longrightarrow\quad p(t)=mv_0.
$$

Use `obtain ⟨v, hv⟩ := hvel` to open the existential hypothesis: v is the velocity it supplies, and hv proves that the velocity is v at every instant. This tactic lets you use a value whose existence has been proved without choosing its numerical value yourself.

The goal `∃ p, ∀ t, s.linearMomentum q t = p` asks for a single conserved momentum. Supply `s.mass * v` with `use`, choose an arbitrary instant with `intro t`, then rewrite the definition and hv. The same way of opening an existence result will help in the boss.

```lean
Statement constant_velocity_conserves_momentum (s : FreeParticle)
    (q : FreeParticle.Trajectory) (hvel : ∃ v : ℝ, ∀ t, s.velocity q t = v) :
    ∃ p : ℝ, ∀ t : Time, s.linearMomentum q t = p := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Choose mass times the constant velocity as your conserved value, then prove it works at an arbitrary instant.

<details>
<summary>Optional fallback hints</summary>

- Use `obtain ⟨v, hv⟩ := hvel`, then `use s.mass * v`, `intro t`, and `rw [FreeParticle.linearMomentum, hv]`.

</details>

**After completing the level:** You exhibited a single momentum value that works throughout the motion. The placement of the existential before the universal matters: the conserved value cannot depend on the instant.

```lean
NewTactic obtain
```

## 8. Boss: energy from the equation of motion

A smooth free-particle trajectory obeys Newton's law at every instant. Prove that its kinetic energy has one value throughout the motion.

$$
ma(t)=0\quad\Longrightarrow\quad E_k(t)=\frac12 mv_0^2\quad\text{for smooth motion}.
$$

The Acceleration boss already established what this equation of motion implies about velocity. Combine that result with the kinetic-energy definition and the existence-proof technique from the preceding level.

The equation of motion and smoothness are explicit assumptions. An arbitrary trajectory does not come with a conservation law.

```lean
Statement free_particle_conserves_energy (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) (hcont : ContDiff ℝ 2 q) :
    ∃ E : ℝ, ∀ t : Time, s.kineticEnergy q t = E := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- What constant quantity does the Acceleration boss supply, and what energy value would it determine?

<details>
<summary>Optional fallback hints</summary>

- Use `obtain ⟨v, hv⟩ := PhysicsGame.newtons_law_uniform_motion s q hLaw hcont`, then `use (1 / 2) * s.mass * v^2`, `intro t`, and `rw [FreeParticle.kineticEnergy, hv]`.

</details>

**After completing the level:** The equation of motion and smoothness imply zero acceleration, then constant velocity, then conserved kinetic energy. You have connected a physical law to a conservation result, using Physlib's existing definitions and theorem. This completes the current mechanics branch.

