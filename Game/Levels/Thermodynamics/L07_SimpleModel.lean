import Game.Metadata
import Game.Doc.Thermodynamics
import Game.Levels.Thermodynamics.L06_ConservedProduct

World "Thermodynamics"
Level 7
Title "The case c = 1"

namespace PhysicsGame

Introduction "Specialise the previous result to the model parameter $c=1$. The real first power simplifies, leaving $U_aV_a=U_bV_b$.

$$
c=1\\quad\\Longrightarrow\\quad U_aV_a=U_bV_b.
$$

The tactic `have h := ...` names an intermediate result. Obtain h from your earned `PhysicsGame.isentropic_energy_volume`, passing 1 for c and then the remaining parameters and hypotheses. `norm_num at h` simplifies its real first powers; `exact h` finishes.

This $c=1$ case is a deliberately simple parameter choice, not a universal value for every gas. For the numerical challenge next, `linarith` combines real arithmetic equalities and inequalities. For example, from a hypothesis `h : 2 * x = 10` it can prove `x = 5`. It solves the arithmetic after the physical invariant has been supplied."

/-- At c = 1, equal entropy conserves U V. -/
TheoremDoc PhysicsGame.isentropic_c_one as "isentropic_c_one" in "Thermodynamics"

/-- At c = 1, equal entropy conserves U V. -/
Statement isentropic_c_one (R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy 1 R s₀ U₀ V₀ N₀ Ua Va N =
      entropy 1 R s₀ U₀ V₀ N₀ Ub Vb N) : Ua * Va = Ub * Vb := by
  Hint "Name the preceding conserved-product result at c = 1, then simplify the powers in that fact."
  Hint (hidden := true) "Use `have h := PhysicsGame.isentropic_energy_volume 1 R s₀ U₀ V₀ N₀ Ua Ub Va Vb N hUa hUb hVa hVb hN hU₀ hV₀ hR hS`, then `norm_num at h` and `exact h`."
  have h := PhysicsGame.isentropic_energy_volume 1 R s₀ U₀ V₀ N₀ Ua Ub Va Vb N hUa hUb hVa hVb hN hU₀ hV₀ hR hS
  norm_num at h
  exact h

Conclusion "For this model parameter, the invariant is $UV$. Reusing the earlier theorem keeps its equal-entropy and positivity assumptions visible."

NewTactic «have» linarith

end PhysicsGame
