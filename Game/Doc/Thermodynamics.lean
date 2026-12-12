import GameApi
import Game.Support.Thermodynamics

/-- Nonnegative absolute temperature in chosen units; Celsius readings require an offset. -/
DefinitionDoc Temperature as "Temperature" in "Thermodynamics"

/-- Nonnegative absolute-temperature coordinate. -/
DefinitionDoc Temperature.val as "Temperature.val" in "Thermodynamics"

/-- Constructs an absolute temperature from `t : ℝ≥0`. -/
DefinitionDoc Temperature.ofNNReal as "ofNNReal" in "Thermodynamics"

/-- `ℝ≥0`: nonnegative real numbers. -/
DefinitionDoc NNReal as "ℝ≥0" in "Thermodynamics"

/-- `Temperature.ofNNReal_val t` proves `(Temperature.ofNNReal t).val = t`. -/
TheoremDoc Temperature.ofNNReal_val as "ofNNReal_val" in "Thermodynamics"

/-- `entropy c R s₀ U₀ V₀ N₀ U V N`: ideal-gas entropy in fixed units.
U, V, N are energy, volume and amount; c, R are model constants; subscript-zero values set references.
Physical states and reference scales are positive. Equal entropy is a separate process assumption. -/
DefinitionDoc entropy as "entropy" in "Thermodynamics"

/-- Natural logarithm; physical inputs here are positive, dimensionless ratios. -/
DefinitionDoc Real.log as "log" in "Thermodynamics"

/-- `Real.log 1 = 0`. -/
TheoremDoc Real.log_one as "log_one" in "Thermodynamics"

/-- Real powers `U ^ c`, used here with positive U. -/
DefinitionDoc Real.rpow as "Real.rpow" in "Thermodynamics"

/-- Equal entropy at fixed N gives `c*Real.log(Ua/Ub) + Real.log(Va/Vb) = 0`.
Pass positivity proofs for Ua, Ub, Va, Vb, N, U₀, V₀, R, then entropy equality hS. -/
TheoremDoc adiabatic_relation_log as "adiabatic_relation_log" in "Thermodynamics"

/-- Equal entropy gives `Ua ^ c * Va = Ub ^ c * Vb`; use the log relation’s positivity proofs and hS. -/
TheoremDoc adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb as "adiabatic conserved product" in "Thermodynamics"
