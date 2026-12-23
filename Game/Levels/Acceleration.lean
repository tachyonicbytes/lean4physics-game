import Game.Metadata
import Game.Doc.Acceleration
import Game.Levels.UniformMotion

open ClassicalMechanics
namespace PhysicsGame

World "Acceleration"
Title "Acceleration"
Introduction "Acceleration measures change in velocity: $a(t)=dv/dt$. Continue studying the same free-particle model, without introducing a different kind of particle.

Calculate interval averages, differentiate an affine velocity law and identify zero acceleration. Then introduce the free-particle equation of motion and the smoothness needed to deduce constant velocity. The boss combines these results to establish uniform motion from Newton's law."


Level 1
Title "Velocity changes"
Introduction "Choose seconds and metres as our consistent coordinate units. A particle's signed velocity is 10 m/s at t₁ and 4 m/s at t₂, three seconds later. Average acceleration is change in velocity divided by elapsed time, so its unit is m/s².

$$
\\bar a=\\frac{v_2-v_1}{\\Delta t}=\\frac{4-10}{3}=-2\\ \\mathrm{m/s^2}.
$$

Use the measurements to calculate the average acceleration. Both endpoint velocities are positive, and the final speed is smaller than the initial speed. The negative average acceleration records the net decrease in signed velocity. Negative instantaneous acceleration can instead increase speed when velocity is negative.

As before, the coordinate API leaves units implicit. We assume measurements of an existing trajectory; we do not impose an equation of motion."

/-- The measured average acceleration is minus two. -/
TheoremDoc PhysicsGame.average_acceleration_example as "average_acceleration_example" in "Acceleration"

/-- The measured average acceleration is minus two. -/
Statement average_acceleration_example (s : FreeParticle) (q : FreeParticle.Trajectory) (t₁ t₂ : Time)
    (hv₁ : s.velocity q t₁ = 10) (hv₂ : s.velocity q t₂ = 4)
    (hΔ : t₂.val - t₁.val = 3) :
    (s.velocity q t₂ - s.velocity q t₁) / (t₂.val - t₁.val) = -2 := by
  Hint "Insert the two velocities and elapsed time, then calculate."
  Hint (hidden := true) "Use `rw [hv₂, hv₁, hΔ]` followed by `norm_num`."
  rw [hv₂, hv₁, hΔ]
  norm_num

Conclusion "The average acceleration is −2 m/s². Endpoint measurements alone do not say that acceleration was constant throughout the interval."


Level 2
Title "A linear velocity law"
Introduction "Suppose the instantaneous velocity of a trajectory is v₀ + a * t.val at every instant. The coefficient a is the slope of its velocity graph.

$$
v(t)=v_0+at\\quad\\Longrightarrow\\quad \\bar a=a.
$$

Prove that every interval with nonzero elapsed time has average acceleration a. First rewrite both velocities using hvel. Then establish the numerator identity with a local fact.

The tactic `have h : P := by` opens a proof of P, then makes the result available as h in the original goal. Indent its proof. Here `ring` proves the change-in-velocity identity; the cancellation theorem finishes the quotient."

/-- Affine velocity has average acceleration a. -/
TheoremDoc PhysicsGame.affine_average_acceleration as "affine_average_acceleration" in "Acceleration"

/-- Affine velocity has average acceleration a. -/
Statement affine_average_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val)
    (t₁ t₂ : Time) (hΔ : t₂.val - t₁.val ≠ 0) :
    (s.velocity q t₂ - s.velocity q t₁) / (t₂.val - t₁.val) = a := by
  Hint "Rewrite the velocity law, use ring for the numerator, and cancel the nonzero elapsed time."
  Hint (hidden := true) "After `rw [hvel, hvel]`, write `have h : (v₀ + a * t₂.val) - (v₀ + a * t₁.val) = a * (t₂.val - t₁.val) := by` with an indented `ring`. Then use `rw [h]` and `exact mul_div_cancel_right₀ a hΔ`."
  rw [hvel, hvel]
  have h : (v₀ + a * t₂.val) - (v₀ + a * t₁.val) = a * (t₂.val - t₁.val) := by
    ring
  rw [h]
  exact mul_div_cancel_right₀ a hΔ

Conclusion "The velocity intercept cancels. Average acceleration depends on the slope a, not the chosen initial velocity or time origin."

NewTactic «have»


Level 3
Title "From values to a function"
Introduction "To differentiate a velocity law, it helps to write equality of entire functions. The hypothesis gives equality at every instant; the goal equates the velocity function with the affine function itself.

$$
v(t)=v_0+at.
$$

The tactic `funext u` proves two functions equal by choosing an arbitrary input u and asking you to prove their outputs equal. The remaining goal is exactly hvel at that instant.

This step lets later rewrites replace a whole function inside Time.deriv."

/-- A pointwise velocity law determines the velocity function. -/
TheoremDoc PhysicsGame.affine_velocity_function as "affine_velocity_function" in "Acceleration"

/-- A pointwise velocity law determines the velocity function. -/
Statement affine_velocity_function (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) :
    s.velocity q = (fun u : Time => v₀ + a * u.val) := by
  Hint "Use function extensionality, then specialise the velocity hypothesis."
  Hint (hidden := true) "Use `funext u`, then `exact hvel u`."
  funext u
  exact hvel u

Conclusion "Equality at every instant gives equality of the functions. You can now rewrite this velocity law even when the function appears inside a derivative."

NewTactic funext


Level 4
Title "Differentiate velocity"
Introduction "Instantaneous acceleration is the time derivative of instantaneous velocity. In the FreeParticle API there is no separate acceleration definition: we write `Time.deriv (s.velocity q) t` directly.

$$
\\frac{d}{dt}(v_0+at)=a.
$$

Use your previous result to replace the entire velocity function by its affine law. Then use the same derivative bridge and real affine certificate as in Uniform motion. This time their input is velocity, so the resulting slope a is acceleration.

The hypothesis describes the velocity of an existing trajectory. This level proves a consequence of that hypothesis; constructing a quadratic position function is a later exercise."

/-- Affine velocity has instantaneous acceleration a. -/
TheoremDoc PhysicsGame.affine_velocity_acceleration as "affine_velocity_acceleration" in "Acceleration"

/-- Affine velocity has instantaneous acceleration a. -/
Statement affine_velocity_acceleration (s : FreeParticle) (q : FreeParticle.Trajectory) (v₀ a : ℝ)
    (hvel : ∀ u : Time, s.velocity q u = v₀ + a * u.val) (t : Time) :
    Time.deriv (s.velocity q) t = a := by
  Hint "Rewrite the velocity function using the previous exercise, then apply the derivative bridge."
  Hint (hidden := true) "Use `rw [PhysicsGame.affine_velocity_function s q v₀ a hvel]`, then `apply Time.deriv_eq_of_hasDerivAt` and `exact PhysicsGame.Calculus.affine_hasDerivAt v₀ a t.val`."
  rw [PhysicsGame.affine_velocity_function s q v₀ a hvel]
  apply Time.deriv_eq_of_hasDerivAt
  exact PhysicsGame.Calculus.affine_hasDerivAt v₀ a t.val

Conclusion "Acceleration is a at every chosen instant. For a linear velocity law, average and instantaneous acceleration agree, just as they did for velocity in uniform motion."


Level 5
Title "Uniform motion has zero acceleration"
Introduction "Return to the position law x₀ + v * t.val. You already proved that its velocity is v at every instant. Show that its acceleration is zero.

$$
v(t)=v\\quad\\Longrightarrow\\quad a(t)=0.
$$

First use `have` and `funext` to name an equality hv between the entire velocity function and the constant function `fun _ : Time => v`. Prove its pointwise goal using `PhysicsGame.linear_velocity_at` from Uniform motion.

Rewrite with hv, then apply Physlib's constant derivative theorem. A nonzero constant velocity still gives zero acceleration: the particle need not be at rest."

/-- Uniform motion has zero acceleration. -/
TheoremDoc PhysicsGame.uniform_motion_zero_acceleration as "uniform_motion_zero_acceleration" in "Acceleration"

/-- Uniform motion has zero acceleration. -/
Statement uniform_motion_zero_acceleration (s : FreeParticle) (x₀ v : ℝ) (t : Time) :
    Time.deriv (s.velocity (fun u : Time => x₀ + v * u.val)) t = 0 := by
  Hint "Name a function equality for the constant velocity, rewrite it, then differentiate the constant."
  Hint (hidden := true) "Write `have hv : s.velocity (fun u : Time => x₀ + v * u.val) = (fun _ : Time => v) := by`, followed by indented `funext u` and `exact PhysicsGame.linear_velocity_at s x₀ v u`. Finish with `rw [hv]` and `exact Time.deriv_const v`."
  have hv : s.velocity (fun u : Time => x₀ + v * u.val) = (fun _ : Time => v) := by
    funext u
    exact PhysicsGame.linear_velocity_at s x₀ v u
  rw [hv]
  exact Time.deriv_const v

Conclusion "Every affine position law has zero acceleration, regardless of its position origin or constant velocity. Acceleration measures change in velocity."


Level 6
Title "The free-particle equation of motion"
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


Level 7
Title "Zero acceleration implies constant velocity"
Introduction "Can we go the other way? Physlib proves that a sufficiently smooth trajectory with zero acceleration everywhere has constant velocity.

$$
a(t)=0\\quad\\Longrightarrow\\quad v(t)=v_0\\quad\\text{for smooth motion}.
$$

The assumption `ContDiff ℝ 2 q` says that q has continuous derivatives through order two. This regularity matters: Lean's derivative operator is defined even for functions without a derivative. A bare equality involving that total operator cannot replace a smoothness assumption.

Use Physlib's `FreeParticle.velocity_const_of_zero_acc q hacc hcont`. Its statement uses `Time.deriv q` for velocity, which is exactly how `s.velocity q` is defined. Lean recognises this equality of definitions.

The conclusion says there exists a single real velocity v valid at every instant. It does not say that v is zero."

/-- Smooth zero-acceleration motion has constant velocity. -/
TheoremDoc PhysicsGame.zero_acceleration_constant_velocity as "zero_acceleration_constant_velocity" in "Acceleration"

/-- Smooth zero-acceleration motion has constant velocity. -/
Statement zero_acceleration_constant_velocity (s : FreeParticle) (q : FreeParticle.Trajectory)
    (hacc : ∀ t : Time, Time.deriv (s.velocity q) t = 0)
    (hcont : ContDiff ℝ 2 q) :
    ∃ v : ℝ, ∀ t : Time, s.velocity q t = v := by
  Hint "Apply the library theorem to the trajectory, zero-acceleration hypothesis and smoothness hypothesis."
  Hint (hidden := true) "Use `exact FreeParticle.velocity_const_of_zero_acc q hacc hcont`."
  exact FreeParticle.velocity_const_of_zero_acc q hacc hcont

Conclusion "For smooth motion, zero acceleration everywhere forces velocity to be constant. Together with the preceding level, this completes our opening study of uniform motion and acceleration. The boss will ask you to combine this result with the free-particle equation of motion."

NewTheorem ClassicalMechanics.FreeParticle.velocity_const_of_zero_acc
NewDefinition ContDiff


Level 8
Title "Boss: Newton's law gives uniform motion"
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
