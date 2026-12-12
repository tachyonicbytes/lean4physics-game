import GameApi
import Game.Support.Physlib

/-- Length has length exponent 1. -/
TheoremDoc Dimension.L𝓭_length as "L𝓭_length" in "Dimensions"

/-- Time has time exponent 1. -/
TheoremDoc Dimension.T𝓭_time as "T𝓭_time" in "Dimensions"

/-- `(d⁻¹).time = -d.time`. -/
TheoremDoc Dimension.inv_time as "inv_time" in "Dimensions"

/-- `(a * b).length = a.length + b.length`. -/
TheoremDoc Dimension.length_mul as "length_mul" in "Dimensions"

/-- `(d⁻¹).length = -d.length`. -/
TheoremDoc Dimension.inv_length as "inv_length" in "Dimensions"

/-- Time has length exponent 0. -/
TheoremDoc Dimension.T𝓭_length as "T𝓭_length" in "Dimensions"

/-- `-0 = 0`. -/
TheoremDoc neg_zero as "neg_zero" in "Quantities"

/-- `a + 0 = a`. -/
TheoremDoc add_zero as "add_zero" in "Quantities"

/-- `(a * b).time = a.time + b.time`. -/
TheoremDoc Dimension.time_mul as "time_mul" in "Dimensions"

/-- Length has time exponent 0. -/
TheoremDoc Dimension.L𝓭_time as "L𝓭_time" in "Dimensions"

/-- `0 + a = a`. -/
TheoremDoc zero_add as "zero_add" in "Quantities"

/-- `distance.val / duration.val = (distance / duration).val`; rewrite backwards to expose division. -/
TheoremDoc WithDim.val_div_val as "val_div_val" in "Quantities"

/-- `div_mul_cancel₀ a hb` proves `a / b * b = a` for `hb : b ≠ 0`. -/
TheoremDoc div_mul_cancel₀ as "div_mul_cancel₀" in "Quantities"

/-- `(a - b).val = a.val - b.val` for quantities with the same dimension. -/
TheoremDoc WithDim.val_sub as "val_sub" in "Quantities"

/-- One km/h is exactly `5 / 18` m/s. -/
TheoremDoc DimSpeed.oneKilometerPerHour_in_SI as "oneKilometerPerHour_in_SI" in "Conversions"
