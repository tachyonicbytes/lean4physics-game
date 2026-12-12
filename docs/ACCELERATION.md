# Acceleration — student walkthrough

This reading preview is generated from the authored Lean levels. It includes
all lesson text, goals, hints and new inventory. Hints appear at their
corresponding proof stages in the game. This document is not a proof checker.

`open ClassicalMechanics` is active, so `FreeParticle` refers to Physlib’s `ClassicalMechanics.FreeParticle`.

## 1. Velocity changes

Choose seconds and metres as our consistent coordinate units. A particle's signed velocity is 10 m/s at t₁ and 4 m/s at t₂, three seconds later. Average acceleration is change in velocity divided by elapsed time, so its unit is m/s².

$$
\bar a=\frac{v_2-v_1}{\Delta t}=\frac{4-10}{3}=-2\ \mathrm{m/s^2}.
$$

Use the measurements to calculate the average acceleration. Both endpoint velocities are positive, and the final speed is smaller than the initial speed. The negative average acceleration records the net decrease in signed velocity. Negative instantaneous acceleration can instead increase speed when velocity is negative.

As before, the coordinate API leaves units implicit. We assume measurements of an existing trajectory; we do not impose an equation of motion.

```lean
Statement average_acceleration_example (s : FreeParticle) (q : FreeParticle.Trajectory) (t₁ t₂ : Time)
    (hv₁ : s.velocity q t₁ = 10) (hv₂ : s.velocity q t₂ = 4)
    (hΔ : t₂.val - t₁.val = 3) :
    (s.velocity q t₂ - s.velocity q t₁) / (t₂.val - t₁.val) = -2 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Insert the two velocities and elapsed time, then calculate.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [hv₂, hv₁, hΔ]` followed by `norm_num`.

</details>

**After completing the level:** The average acceleration is −2 m/s². Endpoint measurements alone do not say that acceleration was constant throughout the interval.

## 2. A linear velocity law

Suppose the instantaneous velocity of a trajectory is v₀ + a * t.val at every instant. The coefficient a is the slope of its velocity graph.

$$
v(t)=v_0+at\quad\Longrightarrow\quad \bar a=a.
$$

Prove that every interval with nonzero elapsed time has average acceleration a. First rewrite both velocities using hvel. Then establish the numerator identity with a local fact.

The tactic `have h : P := by` opens a proof of P, then makes the result available as h in the original goal. Indent its proof. Here `ring` proves the change-in-velocity identity; the cancellation theorem finishes the quotient.

```lean
Statement affine_average_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val)
    (t₁ t₂ : Time) (hΔ : t₂.val - t₁.val ≠ 0) :
    (s.velocity q t₂ - s.velocity q t₁) / (t₂.val - t₁.val) = a := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Rewrite the velocity law, use ring for the numerator, and cancel the nonzero elapsed time.

<details>
<summary>Optional fallback hints</summary>

- After `rw [hvel, hvel]`, write `have h : (v₀ + a * t₂.val) - (v₀ + a * t₁.val) = a * (t₂.val - t₁.val) := by` with an indented `ring`. Then use `rw [h]` and `exact mul_div_cancel_right₀ a hΔ`.

</details>

**After completing the level:** The velocity intercept cancels. Average acceleration depends on the slope a, not the chosen initial velocity or time origin.

```lean
NewTactic «have»
```

## 3. From values to a function

To differentiate a velocity law, it helps to write equality of entire functions. The hypothesis gives equality at every instant; the goal equates the velocity function with the affine function itself.

$$
v(t)=v_0+at.
$$

The tactic `funext u` proves two functions equal by choosing an arbitrary input u and asking you to prove their outputs equal. The remaining goal is exactly hvel at that instant.

This step lets later rewrites replace a whole function inside Time.deriv.

```lean
Statement affine_velocity_function (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) :
    s.velocity q = (fun u : Time => v₀ + a * u.val) := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use function extensionality, then specialise the velocity hypothesis.

<details>
<summary>Optional fallback hints</summary>

- Use `funext u`, then `exact hvel u`.

</details>

**After completing the level:** Equality at every instant gives equality of the functions. You can now rewrite this velocity law even when the function appears inside a derivative.

```lean
NewTactic funext
```

## 4. Differentiate velocity

Instantaneous acceleration is the time derivative of instantaneous velocity. In the FreeParticle API there is no separate acceleration definition: we write `Time.deriv (s.velocity q) t` directly.

$$
\frac{d}{dt}(v_0+at)=a.
$$

Use your previous result to replace the entire velocity function by its affine law. Then use the same derivative bridge and real affine certificate as in Uniform motion. This time their input is velocity, so the resulting slope a is acceleration.

The hypothesis describes the velocity of an existing trajectory. This level proves a consequence of that hypothesis; constructing a quadratic position function is a later exercise.

```lean
Statement affine_velocity_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) (t : Time) :
    Time.deriv (s.velocity q) t = a := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Rewrite the velocity function using the previous exercise, then apply the derivative bridge.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [PhysicsGame.affine_velocity_function s q v₀ a hvel]`, then `apply Time.deriv_eq_of_hasDerivAt` and `exact PhysicsGame.Calculus.affine_hasDerivAt v₀ a t.val`.

</details>

**After completing the level:** Acceleration is a at every chosen instant. For a linear velocity law, average and instantaneous acceleration agree, just as they did for velocity in uniform motion.

## 5. Uniform motion has zero acceleration

Return to the position law x₀ + v * t.val. You already proved that its velocity is v at every instant. Show that its acceleration is zero.

$$
v(t)=v\quad\Longrightarrow\quad a(t)=0.
$$

First use `have` and `funext` to name an equality hv between the entire velocity function and the constant function `fun _ : Time => v`. Prove its pointwise goal using `PhysicsGame.linear_velocity_at` from Uniform motion.

Rewrite with hv, then apply Physlib's constant derivative theorem. A nonzero constant velocity still gives zero acceleration: the particle need not be at rest.

```lean
Statement uniform_motion_zero_acceleration (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    Time.deriv (s.velocity (fun u : Time => x₀ + v * u.val)) t = 0 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Name a function equality for the constant velocity, rewrite it, then differentiate the constant.

<details>
<summary>Optional fallback hints</summary>

- Write `have hv : s.velocity (fun u : Time => x₀ + v * u.val) = (fun _ : Time => v) := by`, followed by indented `funext u` and `exact PhysicsGame.linear_velocity_at s x₀ v u`. Finish with `rw [hv]` and `exact Time.deriv_const v`.

</details>

**After completing the level:** Every affine position law has zero acceleration, regardless of its position origin or constant velocity. Acceleration measures change in velocity.

## 6. The free-particle equation of motion

We can evaluate velocity and acceleration for a trajectory without yet asserting a physical law. Now require the motion to obey Newton's second law with zero net force:

$$m a(t)=0.$$

Physlib writes this condition as `s.NewtonsSecondLaw q t`. The hypothesis hLaw says it holds at every instant. Since the particle's mass is positive, Physlib can cancel it and conclude that acceleration is zero everywhere.

Use `FreeParticle.accel_zero s q hLaw`. Its conclusion uses `Time.deriv (Time.deriv q)`, which agrees with the displayed acceleration by the definition of velocity. The next lesson will explain the smoothness assumption needed to go from zero acceleration to constant velocity.

```lean
Statement free_particle_zero_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) :
    ∀ t : Time, Time.deriv (s.velocity q) t = 0 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Find the theorem connecting the free-particle equation of motion to zero acceleration.

<details>
<summary>Optional fallback hints</summary>

- Use `exact FreeParticle.accel_zero s q hLaw`.

</details>

**After completing the level:** Positive mass lets Physlib deduce zero acceleration from the zero-force equation of motion. The equation is an assumption about the trajectory, while positive mass is stored in the particle.

```lean
NewDefinition ClassicalMechanics.FreeParticle.NewtonsSecondLaw
NewTheorem ClassicalMechanics.FreeParticle.accel_zero
```

## 7. Zero acceleration implies constant velocity

Can we go the other way? Physlib proves that a sufficiently smooth trajectory with zero acceleration everywhere has constant velocity.

$$
a(t)=0\quad\Longrightarrow\quad v(t)=v_0\quad\text{for smooth motion}.
$$

The assumption `ContDiff ℝ 2 q` says that q has continuous derivatives through order two. This regularity matters: Lean's derivative operator is defined even for functions without a derivative. A bare equality involving that total operator cannot replace a smoothness assumption.

Use Physlib's `FreeParticle.velocity_const_of_zero_acc q hacc hcont`. Its statement uses `Time.deriv q` for velocity, which is exactly how `s.velocity q` is defined. Lean recognises this equality of definitions.

The conclusion says there exists a single real velocity v valid at every instant. It does not say that v is zero.

```lean
Statement zero_acceleration_constant_velocity (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hacc : ∀ t : Time, Time.deriv (s.velocity q) t = 0)
    (hcont : ContDiff ℝ 2 q) :
    ∃ v : ℝ, ∀ t : Time, s.velocity q t = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Apply the library theorem to the trajectory, zero-acceleration hypothesis and smoothness hypothesis.

<details>
<summary>Optional fallback hints</summary>

- Use `exact FreeParticle.velocity_const_of_zero_acc q hacc hcont`.

</details>

**After completing the level:** For smooth motion, zero acceleration everywhere forces velocity to be constant. Together with the preceding level, this completes our opening study of uniform motion and acceleration. The boss will ask you to combine this result with the free-particle equation of motion.

```lean
NewTheorem ClassicalMechanics.FreeParticle.velocity_const_of_zero_acc
NewDefinition ContDiff
```

## 8. Boss: Newton's law gives uniform motion

A free particle obeys the zero-force equation of motion at every instant, and its trajectory is twice continuously differentiable. Prove that one velocity describes its entire motion.

The conclusion is that some constant $v_0$ satisfies $v(t)=v_0$ for every t. That constant need not be zero: a free particle can keep moving.

Combine the two preceding results. The particle supplies positive mass, hLaw supplies the equation of motion, and hcont supplies smoothness. No additional physical assumption is needed.

```lean
Statement newtons_law_uniform_motion (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hLaw : ∀ t : Time, s.NewtonsSecondLaw q t) (hcont : ContDiff ℝ 2 q) :
    ∃ v : ℝ, ∀ t : Time, s.velocity q t = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Connect the equation of motion to zero acceleration, and zero acceleration to constant velocity.

<details>
<summary>Optional fallback hints</summary>

- Start with `apply PhysicsGame.zero_acceleration_constant_velocity s q`. In the first `·` goal use `exact PhysicsGame.free_particle_zero_acceleration s q hLaw`; in the second use `exact hcont`.

</details>

**After completing the level:** You have derived uniform motion from the free-particle equation of motion, keeping the positive-mass and smoothness conditions visible. Momentum and kinetic energy will use this result to establish conservation.

