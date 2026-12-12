module

public import Physlib.ClassicalMechanics.FreeParticle.Basic
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul

/-! Real calculus support only; physics definitions come from Physlib. -/

@[expose] public section

namespace PhysicsGame.Calculus

/-- A real affine function has derivative equal to its slope. -/
theorem affine_hasDerivAt (x₀ v τ : ℝ) :
    HasDerivAt (fun σ : ℝ => x₀ + v * σ) v τ := by
  exact (hasDerivAt_const_mul v).const_add x₀

end PhysicsGame.Calculus
