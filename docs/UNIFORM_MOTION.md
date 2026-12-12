# Uniform Motion of a Free Particle — student walkthrough

This reading preview is generated from the authored Lean levels. It includes
all lesson text, goals, hints and new inventory. Hints appear at their
corresponding proof stages in the game. This document is not a proof checker.

`open ClassicalMechanics` is active, so `FreeParticle` refers to Physlib’s `ClassicalMechanics.FreeParticle`.

## 1. Meet the free particle

A free particle is an idealised object with zero net force acting on it. Its mass is positive. We study its motion along a straight line, ignoring its size and internal structure.

Physlib represents the particle with `s : FreeParticle`. This structure stores two fields: `s.mass`, a real number, and `s.mass_pos`, a proof that the mass is positive. The physical condition is $m>0$.

Your first proof is to retrieve that condition. The tactic `exact h` finishes a goal when h already proves it. Here the proof is stored inside the particle itself.

A particle is not its motion. Physlib supplies trajectories separately, and the zero-force equation of motion is a separate proposition. Merely choosing a `FreeParticle` and a trajectory does not prove that the trajectory obeys that equation. We will first study straight-line motions, then connect them to Newton's law in Acceleration.

```lean
Statement free_particle_positive_mass (s : FreeParticle) : 0 < s.mass := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- The particle stores both a mass and a proof that it is positive.

<details>
<summary>Optional fallback hints</summary>

- Use `exact s.mass_pos`.

</details>

**After completing the level:** The positive-mass condition is built into the model, so every Physlib free particle supplies this proof. Next we describe a possible motion by giving its position as a function of time.

```lean
NewTactic exact
NewDefinition ClassicalMechanics.FreeParticle ClassicalMechanics.FreeParticle.mass
NewTheorem ClassicalMechanics.FreeParticle.mass_pos
```

## 2. Position is a function

Welcome! We begin with an object moving along a straight track at a steady velocity. Describe its position at every instant using Physlib's `FreeParticle.Trajectory`, an abbreviation for `Time → ℝ`. A function `q` assigns a position coordinate `q t` to an instant `t`.

$$
x(t)=2+3t,\qquad x(4)=14.
$$

Choose a time origin, a position origin, positive directions and consistent units: seconds and metres in this example. We use `t.val` as the time coordinate in those choices. This coordinate API leaves units implicit, so keep the same units throughout.

The hypothesis `hpos : ∀ u, q u = 2 + 3 * u.val` says that at every instant the position is 2 plus 3 times the time coordinate. Here 2 is the initial position in metres and 3 is the velocity coefficient in metres per second.

Find the position when the time coordinate is 4. `rw [hpos, htime]` replaces the position with the motion law and inserts the time. Then `norm_num` checks the arithmetic. The inventory on the right explains each tactic.

```lean
Statement position_on_a_line (q : FreeParticle.Trajectory) (t : Time)
    (hpos : ∀ u, q u = 2 + 3 * u.val) (htime : t.val = 4) : q t = 14 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use the motion law at the instant in the goal, then insert the time coordinate.

<details>
<summary>Optional fallback hints</summary>

- Try `rw [hpos, htime]`, then `norm_num`.

</details>

**After completing the level:** The trajectory tells us where the object is, rather than only how far it travelled. The coefficient 3 suggests a constant rate of motion; later in this world we will verify it with Physlib's velocity definition.

The familiar `rfl` tactic is also available in this world. A rewrite or calculation may finish a goal without a final `rfl`.

```lean
NewTactic rw norm_num rfl
NewDefinition Time Time.val ClassicalMechanics.FreeParticle.Trajectory
```

## 3. The origin cancels

Write the general straight-line motion law as `q t = x₀ + v * t.val`. The real number `x₀` is the position at time coordinate zero; `v` may be positive, zero or negative.

$$
\Delta x=x(t_2)-x(t_1)=v(t_2-t_1).
$$

Subtract the positions at two instants. Show that the initial position cancels, leaving the coefficient `v` multiplied by the signed elapsed time.

First use `hpos` to rewrite both positions. The new tactic `ring` checks polynomial algebra over real numbers, including expanding brackets and cancelling matching terms. It is useful when the arithmetic contains variables rather than just numbers.

```lean
Statement affine_displacement (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time) :
    q t₂ - q t₁ = v * (t₂.val - t₁.val) := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Replace both position values using hpos. The remaining goal is a polynomial identity.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [hpos, hpos]`, then `ring`.

</details>

**After completing the level:** Changing the chosen position origin changes x₀ but not this displacement. The law gives displacement = v × elapsed time, for any two instants.

```lean
NewTactic ring
```

## 4. The same average on every interval

Average signed velocity is displacement divided by elapsed time. `exact theoremName arguments` uses a theorem to finish a goal. The previous level proved the displacement formula for the motion law `q t = x₀ + v * t.val`.

$$
\bar v=\frac{x(t_2)-x(t_1)}{t_2-t_1}=v,\qquad t_2\ne t_1.
$$

We will prove this in two steps. The tactic `apply` works backwards from a theorem to its assumptions. Use `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))` to choose a middle expression. This creates two equality goals. Start each proof with an indented `·` bullet; Lean shows which goal you are working on.

Reuse your result, `PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂`, to replace the numerator. Then cancel the elapsed time using the inventory theorem `mul_div_cancel_right₀`.

A forward physical interval has positive elapsed time. For this cancellation, the weaker assumption `htime` that it is nonzero is enough. An interval of zero duration cannot determine an average velocity.

```lean
Statement affine_average_velocity (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time)
    (htime : t₂.val - t₁.val ≠ 0) :
    (q t₂ - q t₁) / (t₂.val - t₁.val) = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Choose the displayed middle quotient with Eq.trans. Solve the displacement rewrite and cancellation as two separate goals.
- First connect the original quotient to the middle expression by rewriting its displacement.
- Now cancel the nonzero elapsed time in the middle expression.

<details>
<summary>Optional fallback hints</summary>

- Start with `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))`. Use a `·` bullet for each remaining goal.
- Use `rw [PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂]`.
- Use `exact mul_div_cancel_right₀ v htime`.

</details>

**After completing the level:** Every nonzero interval has the same average signed velocity v. Next we connect this interval calculation to instantaneous velocity.

```lean
NewTactic apply
NewTheorem mul_div_cancel_right₀ Eq.trans
```

## 5. Instantaneous velocity at rest

Instantaneous velocity is the rate of change of position at one instant: the derivative of the trajectory. For a graph, this is its slope at that instant. A horizontal position graph has slope zero.

$$
x(t)=x_0\quad\Longrightarrow\quad v(t)=0.
$$

Physlib writes instantaneous velocity as `s.velocity q t`. Here `s : FreeParticle` supplies the particle model, while `q` supplies the trajectory. Its mass does not enter this kinematic calculation. A trajectory alone does not assert an equation of motion.

The expression `fun _ : Time => x₀` is a constant function: it returns x₀ for every time, ignoring its input.

The tactic `exact h` finishes a goal when `h` proves it. You can also supply a library theorem and its arguments this way.

Use `change` to display the goal as `Time.deriv (fun _ : Time => x₀) t = 0`. Then use Physlib's derivative theorem for constant functions. Constant functions are differentiable, and this theorem supplies their derivative value.

```lean
Statement stationary_velocity (s : FreeParticle) (x₀ : ℝ) (t : Time) :
    s.velocity (fun _ : Time => x₀) t = 0 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Open the definition of velocity with change, then find the constant-function derivative theorem.

<details>
<summary>Optional fallback hints</summary>

- After `change Time.deriv (fun _ : Time => x₀) t = 0`, use `exact Time.deriv_const x₀`.

</details>

**After completing the level:** A stationary position curve has zero instantaneous velocity. This is a result about its motion, obtained from the derivative of its position.

```lean
NewTactic change
NewTheorem Time.deriv_const
NewDefinition ClassicalMechanics.FreeParticle.velocity Time.deriv
```

## 6. A straight line has constant slope

The graph of `x₀ + v * t.val` is a straight line. Its slope is v, so we expect the instantaneous velocity to be v at any chosen instant.

$$
x(t)=x_0+vt\quad\Longrightarrow\quad \frac{dx}{dt}=v.
$$

We supply one mathematical calculus fact: `PhysicsGame.Calculus.affine_hasDerivAt x₀ v τ` proves that the real function `fun σ : ℝ => x₀ + v * σ` has derivative v at coordinate τ. The proposition `HasDerivAt f v τ` is a certificate that this derivative exists and equals v. You do not need to develop calculus from limits here.

First expose `Time.deriv` using `change`, as in the previous level. Physlib's bridge `Time.deriv_eq_of_hasDerivAt` turns a real-coordinate derivative certificate into a time derivative.

The tactic `apply` works backwards: match the bridge's conclusion to the goal, then prove its remaining assumption. Finish by supplying the affine derivative certificate at `t.val`.

```lean
Statement linear_velocity_at (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expose Time.deriv, apply the bridge theorem, then supply the real affine derivative at t.val.
- The remaining goal is a HasDerivAt certificate about a real affine function.

<details>
<summary>Optional fallback hints</summary>

- Start with `change Time.deriv (fun u : Time => x₀ + v * u.val) t = v`, then `apply Time.deriv_eq_of_hasDerivAt`.
- Use `exact PhysicsGame.Calculus.affine_hasDerivAt x₀ v t.val`.

</details>

**After completing the level:** Physlib's instantaneous velocity agrees with the coefficient v. The supplied calculus fact certifies the derivative of a real straight line; the bridge connects that fact to the library's Time and velocity APIs.

```lean
NewTheorem Time.deriv_eq_of_hasDerivAt PhysicsGame.Calculus.affine_hasDerivAt
NewDefinition HasDerivAt
```

## 7. At every instant

Uniform motion means that velocity is constant throughout the motion, not merely that one interval has a particular average.

$$
v(t)=v\quad\text{for every }t.
$$

The goal now begins `∀ t : Time`: the statement must hold at every instant. Use `intro t` to choose an arbitrary instant and leave the velocity equality as your goal. Then reuse your previous theorem `PhysicsGame.linear_velocity_at` at that instant.

Because t is arbitrary, this proves the statement for every instant; checking just a few numerical times would not suffice.

```lean
Statement linear_velocity_everywhere (s : FreeParticle) (x₀ v : ℝ) :
    ∀ t : Time, s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Introduce an arbitrary time, then apply your single-instant result.

<details>
<summary>Optional fallback hints</summary>

- Use `intro t`, then `exact PhysicsGame.linear_velocity_at s x₀ v t`.

</details>

**After completing the level:** You have proved constant velocity at every instant. Uniform motion can have positive, negative or zero velocity; “constant” does not mean “positive”.

```lean
NewTactic intro
```

## 8. Zero is a constant velocity

A stationary object is a special case of constant velocity: its velocity is always zero.

$$
v(t)=0\quad\text{for every }t.
$$

The symbol `∃ v` asks you to provide a velocity that makes the rest of the statement true. Use `use 0` to choose zero. The remaining goal is an equality at every time.

Introduce an arbitrary time, then reuse the stationary-velocity result you proved earlier. This combines an existential witness (“there is a constant”) with a universal claim (“it works at every instant”).

```lean
Statement rest_has_constant_velocity (s : FreeParticle) (x₀ : ℝ) :
    ∃ v : ℝ, ∀ t : Time, s.velocity (fun _ : Time => x₀) t = v := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Choose zero as the witness, introduce the arbitrary time, and reuse your stationary-velocity theorem.

<details>
<summary>Optional fallback hints</summary>

- Use `use 0`, `intro t`, then `exact PhysicsGame.stationary_velocity s x₀ t`.

</details>

**After completing the level:** A constant need not be specified in advance: an existential statement can assert that such a value exists. Here you supplied it explicitly. We will meet similar statements when Physlib derives constant velocity from zero acceleration.

```lean
NewTactic use
```

## 9. Boss: every interval tells the same story

A free particle follows a straight-line trajectory. Show that its average velocity over any nonzero time interval agrees with its instantaneous velocity at the start of that interval.

$$
\frac{x(t_2)-x(t_1)}{t_2-t_1}=v(t_1),\qquad t_2\ne t_1.
$$

This challenge brings together your displacement, average-velocity and instantaneous-velocity results. Decide which earlier results connect the two sides. All the tools you need are already in your inventory. Optional hints are available if you get stuck.

```lean
Statement uniform_average_eq_instantaneous (s : FreeParticle) (x₀ v : ℝ) (t₁ t₂ : Time)
    (htime : t₂.val - t₁.val ≠ 0) :
    ((x₀ + v * t₂.val) - (x₀ + v * t₁.val)) / (t₂.val - t₁.val) =
      s.velocity (fun u : Time => x₀ + v * u.val) t₁ := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Your interval and instantaneous results each identify a velocity. What common value connects them?
- The first goal says the explicit function obeys its own formula at every instant.
- The remaining assumption is already one of your hypotheses.

<details>
<summary>Optional fallback hints</summary>

- Start with `rw [PhysicsGame.linear_velocity_at]`, then `apply PhysicsGame.affine_average_velocity (fun u : Time => x₀ + v * u.val) x₀ v`.
- Use `intro u`, then `rfl`.
- Use `exact htime`.

</details>

**After completing the level:** For uniform motion, every nonzero interval average agrees with instantaneous velocity. That agreement need not hold for a general trajectory.

You evaluated a trajectory, proved a displacement law, checked instantaneous velocity and combined your earlier results. The next world can ask what happens when velocity changes: acceleration.

