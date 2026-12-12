import Game.Metadata
import Game.Doc.UniformMotion

open ClassicalMechanics

World "UniformMotion"
Level 5
Title "Instantaneous velocity at rest"

namespace PhysicsGame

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

end PhysicsGame
