import Game.Metadata
import Game.Doc.UniformMotion


World "UniformMotion"
Title "Uniform Motion of a Free Particle"
Introduction "Meet Physlib's free-particle model, then describe its motion along a straight line. The model stores a positive mass; its trajectory and equation of motion are supplied separately.

For uniform motion, equal time intervals give equal displacements. In a chosen coordinate system the position law is $x(t)=x_0+vt$. We use metres and seconds throughout. The final boss connects interval averages to instantaneous velocity.

Start here after the Natural Number Game. We introduce the Lean tools you need, and supply the calculus fact for a straight line. Acceleration will later connect these motions to the zero-force equation of motion."

open ClassicalMechanics

namespace PhysicsGame

Level 1
Title "Meet the free particle"
Introduction "A free particle is an idealised object with zero net force acting on it. Its mass is positive. We study its motion along a straight line, ignoring its size and internal structure.

Physlib represents the particle with `s : FreeParticle`. This structure stores two fields: `s.mass`, a real number, and `s.mass_pos`, a proof that the mass is positive. The physical condition is $m>0$.

Your first proof is to retrieve that condition. The tactic `exact h` finishes a goal when h already proves it. Here the proof is stored inside the particle itself.

A particle is not its motion. Physlib supplies trajectories separately, and the zero-force equation of motion is a separate proposition. Merely choosing a `FreeParticle` and a trajectory does not prove that the trajectory obeys that equation. We will first study straight-line motions, then connect them to Newton's law in Acceleration."

/-- Free particles have positive mass. -/
TheoremDoc PhysicsGame.free_particle_positive_mass as "free_particle_positive_mass" in "Free particles"

/-- Free particles have positive mass. -/
Statement free_particle_positive_mass (s : FreeParticle) : 0 < s.mass := by
  Hint "The particle stores both a mass and a proof that it is positive."
  Hint (hidden := true) "Use `exact s.mass_pos`."
  exact s.mass_pos

Conclusion "The positive-mass condition is built into the model, so every Physlib free particle supplies this proof. Next we describe a possible motion by giving its position as a function of time."

NewTactic exact
NewDefinition ClassicalMechanics.FreeParticle ClassicalMechanics.FreeParticle.mass
NewTheorem ClassicalMechanics.FreeParticle.mass_pos


Level 2
Title "Position is a function"
Introduction "Welcome! We begin with an object moving along a straight track at a steady velocity. Describe its position at every instant using Physlib's `FreeParticle.Trajectory`, an abbreviation for `Time → ℝ`. A function `q` assigns a position coordinate `q t` to an instant `t`.

$$
x(t)=2+3t,\\qquad x(4)=14.
$$

Choose a time origin, a position origin, positive directions and consistent units: seconds and metres in this example. We use `t.val` as the time coordinate in those choices. This coordinate API leaves units implicit, so keep the same units throughout.

The hypothesis `hpos : ∀ u, q u = 2 + 3 * u.val` says that at every instant the position is 2 plus 3 times the time coordinate. Here 2 is the initial position in metres and 3 is the velocity coefficient in metres per second.

Find the position when the time coordinate is 4. `rw [hpos, htime]` replaces the position with the motion law and inserts the time. Then `norm_num` checks the arithmetic. The inventory on the right explains each tactic."

/-- The trajectory reaches position fourteen at time four. -/
TheoremDoc PhysicsGame.position_on_a_line as "position_on_a_line" in "Uniform motion"

/-- The trajectory reaches position fourteen at time four. -/
Statement position_on_a_line (q : FreeParticle.Trajectory) (t : Time)
    (hpos : ∀ u, q u = 2 + 3 * u.val) (htime : t.val = 4) : q t = 14 := by
  Hint "Use the motion law at the instant in the goal, then insert the time coordinate."
  Hint (hidden := true) "Try `rw [hpos, htime]`, then `norm_num`."
  rw [hpos, htime]
  norm_num

Conclusion "The trajectory tells us where the object is, rather than only how far it travelled. The coefficient 3 suggests a constant rate of motion; later in this world we will verify it with Physlib's velocity definition.

The familiar `rfl` tactic is also available in this world. A rewrite or calculation may finish a goal without a final `rfl`."

NewTactic rw norm_num rfl
NewDefinition Time Time.val ClassicalMechanics.FreeParticle.Trajectory


Level 3
Title "The origin cancels"
Introduction "Write the general straight-line motion law as `q t = x₀ + v * t.val`. The real number `x₀` is the position at time coordinate zero; `v` may be positive, zero or negative.

$$
\\Delta x=x(t_2)-x(t_1)=v(t_2-t_1).
$$

Subtract the positions at two instants. Show that the initial position cancels, leaving the coefficient `v` multiplied by the signed elapsed time.

First use `hpos` to rewrite both positions. The new tactic `ring` checks polynomial algebra over real numbers, including expanding brackets and cancelling matching terms. It is useful when the arithmetic contains variables rather than just numbers."

/-- Affine displacement equals velocity times elapsed time. -/
TheoremDoc PhysicsGame.affine_displacement as "affine_displacement" in "Uniform motion"

/-- Affine displacement equals velocity times elapsed time. -/
Statement affine_displacement (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time) :
    q t₂ - q t₁ = v * (t₂.val - t₁.val) := by
  Hint "Replace both position values using hpos. The remaining goal is a polynomial identity."
  Hint (hidden := true) "Use `rw [hpos, hpos]`, then `ring`."
  rw [hpos, hpos]
  ring

Conclusion "Changing the chosen position origin changes x₀ but not this displacement. The law gives displacement = v × elapsed time, for any two instants."

NewTactic ring


Level 4
Title "The same average on every interval"
Introduction "Average signed velocity is displacement divided by elapsed time. `exact theoremName arguments` uses a theorem to finish a goal. The previous level proved the displacement formula for the motion law `q t = x₀ + v * t.val`.

$$
\\bar v=\\frac{x(t_2)-x(t_1)}{t_2-t_1}=v,\\qquad t_2\\ne t_1.
$$

We will prove this in two steps. The tactic `apply` works backwards from a theorem to its assumptions. Use `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))` to choose a middle expression. This creates two equality goals. Start each proof with an indented `·` bullet; Lean shows which goal you are working on.

Reuse your result, `PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂`, to replace the numerator. Then cancel the elapsed time using the inventory theorem `mul_div_cancel_right₀`.

A forward physical interval has positive elapsed time. For this cancellation, the weaker assumption `htime` that it is nonzero is enough. An interval of zero duration cannot determine an average velocity."

/-- Every nonzero interval has average velocity v. -/
TheoremDoc PhysicsGame.affine_average_velocity as "affine_average_velocity" in "Uniform motion"

/-- Every nonzero interval has average velocity v. -/
Statement affine_average_velocity (q : FreeParticle.Trajectory) (x₀ v : ℝ)
    (hpos : ∀ u, q u = x₀ + v * u.val) (t₁ t₂ : Time)
    (htime : t₂.val - t₁.val ≠ 0) :
    (q t₂ - q t₁) / (t₂.val - t₁.val) = v := by
  Hint "Choose the displayed middle quotient with Eq.trans. Solve the displacement rewrite and cancellation as two separate goals."
  Hint (hidden := true) "Start with `apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))`. Use a `·` bullet for each remaining goal."
  apply Eq.trans (b := v * (t₂.val - t₁.val) / (t₂.val - t₁.val))
  ·
    Hint "First connect the original quotient to the middle expression by rewriting its displacement."
    Hint (hidden := true) "Use `rw [PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂]`."
    rw [PhysicsGame.affine_displacement q x₀ v hpos t₁ t₂]
  ·
    Hint "Now cancel the nonzero elapsed time in the middle expression."
    Hint (hidden := true) "Use `exact mul_div_cancel_right₀ v htime`."
    exact mul_div_cancel_right₀ v htime

Conclusion "Every nonzero interval has the same average signed velocity v. Next we connect this interval calculation to instantaneous velocity."

NewTactic apply
NewTheorem mul_div_cancel_right₀ Eq.trans


Level 5
Title "Instantaneous velocity at rest"
Introduction "Instantaneous velocity is the rate of change of position at one instant: the derivative of the trajectory. For a graph, this is its slope at that instant. A horizontal position graph has slope zero.

$$
x(t)=x_0\\quad\\Longrightarrow\\quad v(t)=0.
$$

Physlib writes instantaneous velocity as `s.velocity q t`. Here `s : FreeParticle` supplies the particle model, while `q` supplies the trajectory. Its mass does not enter this kinematic calculation. A trajectory alone does not assert an equation of motion.

The expression `fun _ : Time => x₀` is a constant function: it returns x₀ for every time, ignoring its input.

The tactic `exact h` finishes a goal when `h` proves it. You can also supply a library theorem and its arguments this way.

Use `change` to display the goal as `Time.deriv (fun _ : Time => x₀) t = 0`. Then use Physlib's derivative theorem for constant functions. Constant functions are differentiable, and this theorem supplies their derivative value."

/-- Constant position gives zero velocity. -/
TheoremDoc PhysicsGame.stationary_velocity as "stationary_velocity" in "Uniform motion"

/-- Constant position gives zero velocity. -/
Statement stationary_velocity (s : FreeParticle) (x₀ : ℝ) (t : Time) :
    s.velocity (fun _ : Time => x₀) t = 0 := by
  Hint "Open the definition of velocity with change, then find the constant-function derivative theorem."
  Hint (hidden := true) "After `change Time.deriv (fun _ : Time => x₀) t = 0`, use `exact Time.deriv_const x₀`."
  change Time.deriv (fun _ : Time => x₀) t = 0
  exact Time.deriv_const x₀

Conclusion "A stationary position curve has zero instantaneous velocity. This is a result about its motion, obtained from the derivative of its position."

NewTactic change
NewTheorem Time.deriv_const
NewDefinition ClassicalMechanics.FreeParticle.velocity Time.deriv


Level 6
Title "A straight line has constant slope"
Introduction "The graph of `x₀ + v * t.val` is a straight line. Its slope is v, so we expect the instantaneous velocity to be v at any chosen instant.

$$
x(t)=x_0+vt\\quad\\Longrightarrow\\quad \\frac{dx}{dt}=v.
$$

We supply one mathematical calculus fact: `PhysicsGame.Calculus.affine_hasDerivAt x₀ v τ` proves that the real function `fun σ : ℝ => x₀ + v * σ` has derivative v at coordinate τ. The proposition `HasDerivAt f v τ` is a certificate that this derivative exists and equals v. You do not need to develop calculus from limits here.

First expose `Time.deriv` using `change`, as in the previous level. Physlib's bridge `Time.deriv_eq_of_hasDerivAt` turns a real-coordinate derivative certificate into a time derivative.

The tactic `apply` works backwards: match the bridge's conclusion to the goal, then prove its remaining assumption. Finish by supplying the affine derivative certificate at `t.val`."

/-- Affine velocity equals the slope. -/
TheoremDoc PhysicsGame.linear_velocity_at as "linear_velocity_at" in "Uniform motion"

/-- Affine velocity equals the slope. -/
Statement linear_velocity_at (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  Hint "Expose Time.deriv, apply the bridge theorem, then supply the real affine derivative at t.val."
  Hint (hidden := true) "Start with `change Time.deriv (fun u : Time => x₀ + v * u.val) t = v`, then `apply Time.deriv_eq_of_hasDerivAt`."
  change Time.deriv (fun u : Time => x₀ + v * u.val) t = v
  apply Time.deriv_eq_of_hasDerivAt
  Hint "The remaining goal is a HasDerivAt certificate about a real affine function."
  Hint (hidden := true) "Use `exact PhysicsGame.Calculus.affine_hasDerivAt x₀ v t.val`."
  exact PhysicsGame.Calculus.affine_hasDerivAt x₀ v t.val

Conclusion "Physlib's instantaneous velocity agrees with the coefficient v. The supplied calculus fact certifies the derivative of a real straight line; the bridge connects that fact to the library's Time and velocity APIs."

NewTheorem Time.deriv_eq_of_hasDerivAt PhysicsGame.Calculus.affine_hasDerivAt
NewDefinition HasDerivAt


Level 7
Title "At every instant"
Introduction "Uniform motion means that velocity is constant throughout the motion, not merely that one interval has a particular average.

$$
v(t)=v\\quad\\text{for every }t.
$$

The goal now begins `∀ t : Time`: the statement must hold at every instant. Use `intro t` to choose an arbitrary instant and leave the velocity equality as your goal. Then reuse your previous theorem `PhysicsGame.linear_velocity_at` at that instant.

Because t is arbitrary, this proves the statement for every instant; checking just a few numerical times would not suffice."

/-- Affine velocity is constant. -/
TheoremDoc PhysicsGame.linear_velocity_everywhere as "linear_velocity_everywhere" in "Uniform motion"

/-- Affine velocity is constant. -/
Statement linear_velocity_everywhere (s : FreeParticle) (x₀ v : ℝ) :
    ∀ t : Time, s.velocity (fun u : Time => x₀ + v * u.val) t = v := by
  Hint "Introduce an arbitrary time, then apply your single-instant result."
  Hint (hidden := true) "Use `intro t`, then `exact PhysicsGame.linear_velocity_at s x₀ v t`."
  intro t
  exact PhysicsGame.linear_velocity_at s x₀ v t

Conclusion "You have proved constant velocity at every instant. Uniform motion can have positive, negative or zero velocity; “constant” does not mean “positive”."

NewTactic intro


Level 8
Title "Zero is a constant velocity"
Introduction "A stationary object is a special case of constant velocity: its velocity is always zero.

$$
v(t)=0\\quad\\text{for every }t.
$$

The symbol `∃ v` asks you to provide a velocity that makes the rest of the statement true. Use `use 0` to choose zero. The remaining goal is an equality at every time.

Introduce an arbitrary time, then reuse the stationary-velocity result you proved earlier. This combines an existential witness (“there is a constant”) with a universal claim (“it works at every instant”)."

/-- Rest is uniform motion with velocity zero. -/
TheoremDoc PhysicsGame.rest_has_constant_velocity as "rest_has_constant_velocity" in "Uniform motion"

/-- Rest is uniform motion with velocity zero. -/
Statement rest_has_constant_velocity (s : FreeParticle) (x₀ : ℝ) :
    ∃ v : ℝ, ∀ t : Time, s.velocity (fun _ : Time => x₀) t = v := by
  Hint "Choose zero as the witness, introduce the arbitrary time, and reuse your stationary-velocity theorem."
  Hint (hidden := true) "Use `use 0`, `intro t`, then `exact PhysicsGame.stationary_velocity s x₀ t`."
  use 0
  intro t
  exact PhysicsGame.stationary_velocity s x₀ t

Conclusion "A constant need not be specified in advance: an existential statement can assert that such a value exists. Here you supplied it explicitly. We will meet similar statements when Physlib derives constant velocity from zero acceleration."

NewTactic use


Level 9
Title "Boss: every interval tells the same story"
Introduction "A free particle follows a straight-line trajectory. Show that its average velocity over any nonzero time interval agrees with its instantaneous velocity at the start of that interval.

$$
\\frac{x(t_2)-x(t_1)}{t_2-t_1}=v(t_1),\\qquad t_2\\ne t_1.
$$

This challenge brings together your displacement, average-velocity and instantaneous-velocity results. Decide which earlier results connect the two sides. All the tools you need are already in your inventory. Optional hints are available if you get stuck."

/-- Affine average and instantaneous velocities agree on nonzero intervals. -/
TheoremDoc PhysicsGame.uniform_average_eq_instantaneous as "uniform_average_eq_instantaneous" in "Uniform motion"

/-- Affine average and instantaneous velocities agree on nonzero intervals. -/
Statement uniform_average_eq_instantaneous (s : FreeParticle) (x₀ v : ℝ) (t₁ t₂ : Time)
    (htime : t₂.val - t₁.val ≠ 0) :
    ((x₀ + v * t₂.val) - (x₀ + v * t₁.val)) / (t₂.val - t₁.val) =
      s.velocity (fun u : Time => x₀ + v * u.val) t₁ := by
  Hint "Your interval and instantaneous results each identify a velocity. What common value connects them?"
  Hint (hidden := true) "Start with `rw [PhysicsGame.linear_velocity_at]`, then `apply PhysicsGame.affine_average_velocity (fun u : Time => x₀ + v * u.val) x₀ v`."
  rw [PhysicsGame.linear_velocity_at]
  apply PhysicsGame.affine_average_velocity (fun u : Time => x₀ + v * u.val) x₀ v
  ·
    Hint "The first goal says the explicit function obeys its own formula at every instant."
    Hint (hidden := true) "Use `intro u`, then `rfl`."
    intro u
    rfl
  ·
    Hint "The remaining assumption is already one of your hypotheses."
    Hint (hidden := true) "Use `exact htime`."
    exact htime

Conclusion "For uniform motion, every nonzero interval average agrees with instantaneous velocity. That agreement need not hold for a general trajectory.

You evaluated a trajectory, proved a displacement law, checked instantaneous velocity and combined your earlier results. The next world can ask what happens when velocity changes: acceleration."

end PhysicsGame
