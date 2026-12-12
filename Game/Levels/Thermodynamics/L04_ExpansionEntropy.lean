import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 4
Title "Expansion at fixed internal energy"

namespace PhysicsGame

Introduction "Compare two ideal-gas equilibrium states with U = N = 1. Keep all reference values at 1 and double the volume from 1 to 2.

$$
\\Delta S=R\\ln 2.
$$

Subtract the initial entropy from the final entropy. The result should be $R\\ln 2$: only the volume term changes. Again use `norm_num` with the entropy formula and log(1) rule.

For the physical model R is positive, so this is a positive entropy change. This comparison alone does not specify a path, heat transfer or work. In the ideal-gas model a free expansion of an isolated gas can have this combination of fixed internal energy and increasing entropy; it is not an isentropic expansion."

/-- Doubling normalised volume at fixed energy changes entropy by R log(2). -/
TheoremDoc PhysicsGame.expansion_entropy_change as "expansion_entropy_change" in "Thermodynamics"

/-- Doubling normalised volume at fixed energy changes entropy by R log(2). -/
Statement expansion_entropy_change (c R s₀ : ℝ) :
    entropy c R s₀ 1 1 1 1 2 1 - entropy c R s₀ 1 1 1 1 1 1 =
      R * Real.log 2 := by
  Hint "Both states share their energy and amount terms. Expand the formulas and simplify log(1)."
  Hint (hidden := true) "Use `norm_num [entropy, Real.log_one]`."
  norm_num [entropy, Real.log_one]

Conclusion "Entropy changes by $R\\ln 2$ in this comparison. Entropy and internal energy are distinct state quantities: one can change while the other stays fixed."



end PhysicsGame
