import Game.Metadata
import Game.Doc.Thermodynamics
import Game.Levels.Thermodynamics.L07_SimpleModel

World "Thermodynamics"
Level 8
Title "Boss: compress an ideal gas"

namespace PhysicsGame

Introduction "An ideal gas undergoes an isentropic compression in the model with $c=1$. The initial internal energy is $U_a=2$ and volume is $V_a=8$; the final internal energy is $U_b=4$. All values use fixed consistent units. Determine the final volume $V_b$.

$$
U_a=2,\\quad V_a=8,\\quad U_b=4,\\quad S_a=S_b.
$$

Find an invariant from the preceding lessons that connects these states, then solve for the unknown volume. You already have the physical relation and arithmetic tools you need. Known positive numerical values can be certified with `(by norm_num)` when applying your earlier theorem.

Equal entropy is an explicit assumption about this process. The endpoint numbers alone do not establish it, and an adiabatic process need not be isentropic if it is irreversible."

/-- The given isentropic compression halves the volume. -/
TheoremDoc PhysicsGame.isentropic_compression_volume as "isentropic_compression_volume" in "Thermodynamics"

/-- The given isentropic compression halves the volume. -/
Statement isentropic_compression_volume (R s₀ U₀ V₀ N₀ N Vb : ℝ) (hVb : 0 < Vb) (hN : 0 < N)
    (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy 1 R s₀ U₀ V₀ N₀ 2 8 N =
      entropy 1 R s₀ U₀ V₀ N₀ 4 Vb N) : Vb = 4 := by
  Hint "Use the c = 1 invariant to obtain a linear equation for Vb, then solve it."
  Hint (hidden := true) "Use `have h := PhysicsGame.isentropic_c_one R s₀ U₀ V₀ N₀ 2 4 8 Vb N (by norm_num) (by norm_num) (by norm_num) hVb hN hU₀ hV₀ hR hS`, then `linarith`."
  have h := PhysicsGame.isentropic_c_one R s₀ U₀ V₀ N₀ 2 4 8 Vb N (by norm_num) (by norm_num) (by norm_num) hVb hN hU₀ hV₀ hR hS
  linarith

Conclusion "The volume falls from 8 to 4 as internal energy doubles from 2 to 4, while $UV$ stays 16. You have now explored absolute temperature, entropy changes and a genuine thermodynamic invariant using Physlib."


end PhysicsGame
