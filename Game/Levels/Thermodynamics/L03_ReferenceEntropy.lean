import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 3
Title "Entropy at a reference state"

namespace PhysicsGame

Introduction "Now describe an ideal-gas state. The variables are macroscopic: $U$ is internal energy, $V$ is volume, and $N$ is the amount of gas. Physical states and reference scales are positive. We will compare states at fixed $N$, with equal entropy when a process is isentropic.

Physlib represents this model through an entropy function, not an IdealGas structure. Its function is `entropy c R s₀ U₀ V₀ N₀ U V N`. R is the matching gas constant; c is a dimensionless model parameter. The reference constants U₀, V₀, N₀ and s₀ fix the entropy convention.

$$
\\begin{aligned}
S(U,V,N)={}&Ns_0+NR\\Bigl[c\\ln(U/U_0)\\\\ %
&\\qquad+\\ln(V/V_0)\\\\ %
&\\qquad-(c+1)\\ln(N/N_0)\\Bigr].
\\end{aligned}
$$

This is the entropy formula represented by Physlib. You need not develop logarithms: `Real.log` is the natural logarithm, and `Real.log_one` says $\\ln 1=0$.

Choose consistent units so the positive reference values U₀, V₀ and N₀ are all 1. At the reference state $U=V=N=1$, every ratio is 1. Prove that the entropy is s₀. `norm_num [entropy, Real.log_one]` opens the supplied formula and calculates."

/-- The normalised reference state has entropy s₀. -/
TheoremDoc PhysicsGame.reference_state_entropy as "reference_state_entropy" in "Thermodynamics"

/-- The normalised reference state has entropy s₀. -/
Statement reference_state_entropy (c R s₀ : ℝ) : entropy c R s₀ 1 1 1 1 1 1 = s₀ := by
  Hint "Open the entropy formula: all three logarithms are log(1)."
  Hint (hidden := true) "Use `norm_num [entropy, Real.log_one]`."
  norm_num [entropy, Real.log_one]

Conclusion "The reference value s₀ sets the entropy convention for this normalised amount of gas. The ratios inside the logarithms compare like quantities, so they are dimensionless."

NewDefinition entropy Real.log
NewTheorem Real.log_one

end PhysicsGame
