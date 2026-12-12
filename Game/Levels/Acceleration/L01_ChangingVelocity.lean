import Game.Metadata
import Game.Doc.Acceleration

open ClassicalMechanics

World "Acceleration"
Level 1
Title "Velocity changes"

namespace PhysicsGame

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



end PhysicsGame
