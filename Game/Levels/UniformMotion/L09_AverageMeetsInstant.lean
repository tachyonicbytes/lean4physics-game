import Game.Metadata
import Game.Doc.UniformMotion
import Game.Levels.UniformMotion.L04_AverageVelocity
import Game.Levels.UniformMotion.L06_LinearVelocity
open ClassicalMechanics

World "UniformMotion"
Level 9
Title "Boss: every interval tells the same story"

namespace PhysicsGame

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
