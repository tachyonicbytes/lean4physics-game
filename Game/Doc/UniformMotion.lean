import GameApi
import Game.Support.UniformMotion

/-- Instants; `t.val` is the coordinate in a chosen origin and time unit. -/
DefinitionDoc Time as "Time" in "Trajectories"

/-- Time coordinate; `t₂.val - t₁.val` is signed elapsed time. -/
DefinitionDoc Time.val as "Time.val" in "Trajectories"

/-- `Time → ℝ`: position over time; no equation of motion is assumed. -/
DefinitionDoc ClassicalMechanics.FreeParticle.Trajectory as "Trajectory" in "Trajectories"

/-- Positive mass; trajectories and equations of motion are supplied separately. -/
DefinitionDoc ClassicalMechanics.FreeParticle as "FreeParticle" in "Free particles"

/-- `s.velocity q t = Time.deriv q t`: signed velocity; units are implicit. -/
DefinitionDoc ClassicalMechanics.FreeParticle.velocity as "velocity" in "Trajectories"

/-- Time derivative. Lean defines it everywhere; physical use requires differentiability. -/
DefinitionDoc Time.deriv as "Time.deriv" in "Calculus"

/-- `HasDerivAt f v τ` certifies that f has derivative v at τ. -/
DefinitionDoc HasDerivAt as "HasDerivAt" in "Calculus"

/-- `Time.deriv_const x₀` proves that a constant position has derivative zero. -/
TheoremDoc Time.deriv_const as "deriv_const" in "Calculus"

/-- Converts a real-coordinate `HasDerivAt` certificate into a `Time.deriv` equality. -/
TheoremDoc Time.deriv_eq_of_hasDerivAt as "deriv_eq_of_hasDerivAt" in "Calculus"

/-- `affine_hasDerivAt x₀ v τ`: the real function `x₀ + v * σ` has derivative v. -/
TheoremDoc PhysicsGame.Calculus.affine_hasDerivAt as "affine_hasDerivAt" in "Calculus"

/-- `mul_div_cancel_right₀ v hΔ` proves `v * Δ / Δ = v` for `hΔ : Δ ≠ 0`. -/
TheoremDoc mul_div_cancel_right₀ as "mul_div_cancel_right₀" in "Motion algebra"

/-- Fixed, strictly positive mass; kilograms in these lessons. -/
DefinitionDoc ClassicalMechanics.FreeParticle.mass as "mass" in "Free particles"

/-- `exact s.mass_pos` proves `0 < s.mass`. -/
TheoremDoc ClassicalMechanics.FreeParticle.mass_pos as "mass_pos" in "Free particles"

/-- `apply Eq.trans (b := middle)` creates goals `a = middle` and `middle = c`. Use separate `·` bullets. -/
TheoremDoc Eq.trans as "Eq.trans" in "Motion algebra"
