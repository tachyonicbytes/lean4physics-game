import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 6
Title "A conserved energy-volume product"

namespace PhysicsGame

Introduction "Physlib also expresses the same equal-entropy relation without logarithms: Ua^c * Va = Ub^c * Vb.

$$
U_a^c V_a=U_b^c V_b.
$$

Here c is a real number. Lean writes the real power using `Real.rpow`; the notation `Ua ^ c` chooses it because c has type ℝ. Positive energies make these real powers suitable for the thermodynamic model.

Use `adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb` with the same hypotheses as before. Its name is long, but the proof has the same structure: positive state data plus equal entropy imply a relation between the two states."

/-- Equal entropy at fixed amount conserves U^c V. -/
TheoremDoc PhysicsGame.isentropic_energy_volume as "isentropic_energy_volume" in "Thermodynamics"

/-- Equal entropy at fixed amount conserves U^c V. -/
Statement isentropic_energy_volume (c R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy c R s₀ U₀ V₀ N₀ Ua Va N =
      entropy c R s₀ U₀ V₀ N₀ Ub Vb N) : Ua ^ c * Va = Ub ^ c * Vb := by
  Hint "The conserved-product theorem takes the same arguments as the logarithmic theorem."
  Hint (hidden := true) "Use `exact adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb hUa hUb hVa hVb hN hU₀ hV₀ hR hS`."
  exact adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb hUa hUb hVa hVb hN hU₀ hV₀ hR hS

Conclusion "The product U^c * V is the same at the two isentropic states. This is the actual invariant proved by the pinned Physlib model; it is not yet a statement about pressure or a complete heat-engine cycle."

NewDefinition Real.rpow
NewTheorem adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb

end PhysicsGame
