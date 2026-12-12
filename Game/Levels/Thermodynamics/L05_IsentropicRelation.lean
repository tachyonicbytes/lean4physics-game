import Game.Metadata
import Game.Doc.Thermodynamics

World "Thermodynamics"
Level 5
Title "Equal entropy constrains the states"

namespace PhysicsGame

Introduction "An isentropic process keeps entropy constant. A reversible adiabatic process is an important example. Adiabatic means no heat transfer; that condition alone does not ensure constant entropy for an irreversible process.

$$
c\\ln\\!\\left(\\frac{U_a}{U_b}\\right)+\\ln\\!\\left(\\frac{V_a}{V_b}\\right)=0.
$$

The hypothesis hS says that the two states have equal entropy at the same N. Physlib's `adiabatic_relation_log` turns it into c*log(Ua/Ub) + log(Va/Vb) = 0.

All energy and volume values, the amount N, the reference energy and volume, and R carry explicit positivity hypotheses. Pass them to the theorem in their displayed order, then hS. The reference amount N₀ is unchanged on both sides; physical use also chooses it positive, though this library implication does not need that hypothesis.

This level uses a provided thermodynamic theorem. You do not need to manipulate logarithms yourself."

/-- Equal entropy at fixed amount gives the logarithmic relation. -/
TheoremDoc PhysicsGame.isentropic_log_relation as "isentropic_log_relation" in "Thermodynamics"

/-- Equal entropy at fixed amount gives the logarithmic relation. -/
Statement isentropic_log_relation (c R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy c R s₀ U₀ V₀ N₀ Ua Va N =
      entropy c R s₀ U₀ V₀ N₀ Ub Vb N) : c * Real.log (Ua / Ub) + Real.log (Va / Vb) = 0 := by
  Hint "Apply the library result with the eight positivity proofs, then the equal-entropy proof."
  Hint (hidden := true) "Use `exact adiabatic_relation_log hUa hUb hVa hVb hN hU₀ hV₀ hR hS`."
  exact adiabatic_relation_log hUa hUb hVa hVb hN hU₀ hV₀ hR hS

Conclusion "Equal entropy couples internal energy and volume. The equation is a relation between two states, with the amount of gas held fixed."

NewTheorem adiabatic_relation_log

end PhysicsGame
