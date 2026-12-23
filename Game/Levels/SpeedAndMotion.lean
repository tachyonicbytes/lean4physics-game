import Game.Metadata
import Game.Doc.Theorems
import Game.Doc.Definitions

namespace PhysicsGame

World "SpeedAndMotion"
Title "Optional: units and dimensions"
Introduction "This optional branch explores how Physlib represents units and dimensions. You can continue to Acceleration or Thermodynamics without completing it. Review dimensions, calculate average speed and signed average velocity, then convert kilometres per hour to metres per second.

We assume you have completed the Natural Number Game. New physics concepts and additional Lean tools are introduced as you need them.

All quantities and conversion results come from Physlib. We use a straight track and a consistent unit choice when working with position coordinates."


Level 1
Title "Length has a dimension"
Introduction "Welcome to the optional units and dimensions branch. These lessons explore how Physlib keeps track of physical dimensions; they are not required for the motion or thermal worlds.

A dimension records the kind of quantity we measure. Lengths might be measured in metres or kilometres; both have the same dimension.

Physlib calls the length dimension `Dimension.L𝓭`. The projection `.length` reads its length exponent. For length itself, that exponent is 1.

The library theorem `Dimension.L𝓭_length` says exactly this. Use `exact` to supply it as a proof. You can copy unfamiliar symbols from the goal or inventory."

/-- The length exponent of the length dimension is one. -/
TheoremDoc PhysicsGame.length_dimension as "length_dimension" in "Speed and motion"

/-- The length exponent of the length dimension is one. -/
Statement length_dimension : Dimension.L𝓭.length = 1 := by
  Hint "Use the inventory theorem: `exact Dimension.L𝓭_length`."
  exact Dimension.L𝓭_length

Conclusion "A dimension is different from a unit, and neither is a numerical measurement. We have identified the dimension of length without choosing a metre or a kilometre."

NewTheorem Dimension.L𝓭_length
NewDefinition Dimension Dimension.length Dimension.L𝓭


Level 2
Title "Time has its own dimension"
Introduction "A duration also has a dimension. Physlib calls it `Dimension.T𝓭`, and `.time` reads the time exponent.

Prove that a duration has time exponent 1. Find the matching library theorem in the inventory.

These dimensions use Physlib's LTMCT basis: length, time, mass, charge and temperature."

/-- The time exponent of the time dimension is one. -/
TheoremDoc PhysicsGame.time_dimension as "time_dimension" in "Speed and motion"

/-- The time exponent of the time dimension is one. -/
Statement time_dimension : Dimension.T𝓭.time = 1 := by
  Hint "Look for `Dimension.T𝓭_time` in the inventory."
  exact Dimension.T𝓭_time

Conclusion "Length and time are the two ingredients we need for speed."

NewTheorem Dimension.T𝓭_time
NewDefinition Dimension.time Dimension.T𝓭


Level 3
Title "Per second"
Introduction "The word “per” introduces division. In metres per second, time appears in the denominator.

Physlib writes an inverse dimension using `⁻¹`. Its theorem `Dimension.inv_time d` tells us that the time exponent of `d⁻¹` is the negative of the time exponent of `d`.

Use `rw [Dimension.inv_time]`, then the time-dimension theorem from the previous level."

/-- The reciprocal time dimension has time exponent minus one. -/
TheoremDoc PhysicsGame.reciprocal_time_dimension as "reciprocal_time_dimension" in "Speed and motion"

/-- The reciprocal time dimension has time exponent minus one. -/
Statement reciprocal_time_dimension : Dimension.T𝓭⁻¹.time = -1 := by
  Hint "First use `rw [Dimension.inv_time]` to read the exponent of an inverse."
  rw [Dimension.inv_time]
  Hint "Now replace `Dimension.T𝓭.time` using `rw [Dimension.T𝓭_time]`."
  rw [Dimension.T𝓭_time]

Conclusion "An inverse time has exponent −1. This is the time part of the dimension of speed."

NewTheorem Dimension.inv_time


Level 4
Title "The length part of speed"
Introduction "Average speed is distance travelled divided by elapsed time. Its dimension is therefore length multiplied by inverse time:

`Dimension.L𝓭 * Dimension.T𝓭⁻¹`

Multiplying dimensions adds their exponents. The theorem `Dimension.length_mul` expresses that rule for the length exponent.

Use it to open the product. Then use the length exponents of length and inverse time. The inventory includes `neg_zero` and `add_zero` to finish the arithmetic."

/-- The speed dimension has length exponent one. -/
TheoremDoc PhysicsGame.speed_length_dimension as "speed_length_dimension" in "Speed and motion"

/-- The speed dimension has length exponent one. -/
Statement speed_length_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).length = 1 := by
  Hint "Use `rw [Dimension.length_mul, Dimension.L𝓭_length, Dimension.inv_length, Dimension.T𝓭_length]`."
  rw [Dimension.length_mul, Dimension.L𝓭_length, Dimension.inv_length, Dimension.T𝓭_length]
  Hint "The goal is now arithmetic with zero. Use `rw [neg_zero, add_zero]`."
  rw [neg_zero, add_zero]

Conclusion "Speed has length exponent 1. Doubling a unit of length changes how we write a speed, too."

NewTheorem Dimension.length_mul Dimension.inv_length Dimension.T𝓭_length neg_zero add_zero


Level 5
Title "The time part of speed"
Introduction "Now find the time exponent of the same speed dimension.

Use `Dimension.time_mul`. A pure length has time exponent zero; an inverse time has time exponent −1. You have already seen how to combine these rules."

/-- The speed dimension has time exponent minus one. -/
TheoremDoc PhysicsGame.speed_time_dimension as "speed_time_dimension" in "Speed and motion"

/-- The speed dimension has time exponent minus one. -/
Statement speed_time_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).time = -1 := by
  Hint "Read the time exponent of the product with `rw [Dimension.time_mul]`."
  rw [Dimension.time_mul, Dimension.L𝓭_time, Dimension.inv_time, Dimension.T𝓭_time, zero_add]

Conclusion "Together, the two exponents give length to the power 1 and time to the power −1: L/T. We can now work with measured quantities."

NewTheorem Dimension.time_mul Dimension.L𝓭_time zero_add


Level 6
Title "A quantity with units"
Introduction "A dimension alone has no numerical magnitude. Physlib's `WithDim d ℝ` attaches a dimension `d` to a real numerical value, written `.val`.

Assume a consistent choice of units throughout the calculation: for example, metres for length and seconds for time. Dividing a tagged length by a tagged duration produces a quantity with the speed dimension.

The library theorem `WithDim.val_div_val` relates this division to division of the underlying numbers. It is written in the opposite direction from our goal. A reverse rewrite, `rw [← WithDim.val_div_val]`, will close the goal."

/-- Dividing dimension-tagged length by time divides their numerical values. -/
TheoremDoc PhysicsGame.distance_over_time_value as "distance_over_time_value" in "Speed and motion"

/-- Dividing dimension-tagged length by time divides their numerical values. -/
Statement distance_over_time_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ) :
    (distance / duration).val = distance.val / duration.val := by
  Hint "Rewrite from right to left with `rw [← WithDim.val_div_val]`."
  rw [← WithDim.val_div_val]

Conclusion "Lean keeps the dimension on the quotient while ordinary division computes its value. We use ℝ here, so the same operation can later describe signed velocity."

NewTheorem WithDim.val_div_val
NewDefinition WithDim WithDim.val


Level 7
Title "Twenty metres in four seconds"
Introduction "A runner travels 20 metres in 4 seconds. Show that their average speed is 5 metres per second.

The hypotheses give the measured values. First rewrite the quotient using the previous library theorem, then rewrite with `hdistance` and `hduration`.

You now have a numerical equality over the real numbers. The new tactic `norm_num` checks arithmetic such as `20 / 4 = 5`.

Average speed describes the whole interval; it does not assert that the runner moved at constant speed."

/-- Twenty metres travelled in four seconds gives average speed five metres per second. -/
TheoremDoc PhysicsGame.average_speed_example as "average_speed_example" in "Speed and motion"

/-- Twenty metres travelled in four seconds gives average speed five metres per second. -/
Statement average_speed_example (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hdistance : distance.val = 20) (hduration : duration.val = 4) :
    (distance / duration).val = 5 := by
  Hint "Expose the numerical division and insert the measurements: `rw [← WithDim.val_div_val, hdistance, hduration]`."
  rw [← WithDim.val_div_val, hdistance, hduration]
  Hint "Use `norm_num` to check the arithmetic."
  norm_num

Conclusion "Your first numerical physics calculation used actual Physlib quantities, with their dimensions carried by their types."


Level 8
Title "Speed times time"
Introduction "The relation “average speed = distance / duration” also lets us recover the distance by multiplying by the duration.

The duration must be nonzero to cancel it. A physical measurement interval has positive duration, but the weaker hypothesis `htime : duration.val ≠ 0` is enough for this algebraic step.

Rewrite to numerical values, then apply `div_mul_cancel₀` with `htime`. The statement is about numerical values in the same consistent unit choice."

/-- Multiplying a length-over-time value by its nonzero duration recovers the length value. -/
TheoremDoc PhysicsGame.recover_distance_value as "recover_distance_value" in "Speed and motion"

/-- Multiplying a length-over-time value by its nonzero duration recovers the length value. -/
Statement recover_distance_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (htime : duration.val ≠ 0) :
    (distance / duration).val * duration.val = distance.val := by
  Hint "First use `rw [← WithDim.val_div_val]`."
  rw [← WithDim.val_div_val]
  Hint "The cancellation theorem needs the denominator to be nonzero: `exact div_mul_cancel₀ distance.val htime`."
  exact div_mul_cancel₀ distance.val htime

Conclusion "The nonzero condition matters. Lean's division is defined even at zero, so it is our responsibility to state the physical domain where cancellation is valid."

NewTheorem div_mul_cancel₀


Level 9
Title "Where did you finish?"
Introduction "Choose an origin and a positive direction along a straight track. Represent position coordinates as tagged lengths in the same unit system.

Displacement is final position minus initial position. It can be negative, unlike distance travelled.

Use `WithDim.val_sub` to show how subtraction acts on the coordinate values. Check the order of its two arguments."

/-- Subtracting tagged positions subtracts their coordinate values. -/
TheoremDoc PhysicsGame.displacement_value as "displacement_value" in "Speed and motion"

/-- Subtracting tagged positions subtracts their coordinate values. -/
Statement displacement_value (start finish : WithDim Dimension.L𝓭 ℝ) :
    (finish - start).val = finish.val - start.val := by
  Hint "Keep the arguments in subtraction order: `exact WithDim.val_sub finish start`."
  exact WithDim.val_sub finish start

Conclusion "Distance travelled counts the whole path. Displacement only compares the endpoints. On a round trip, displacement is zero even when distance travelled is positive."

NewTheorem WithDim.val_sub


Level 10
Title "Moving in the negative direction"
Introduction "An object starts at coordinate 5 metres and finishes at coordinate 1 metre after 2 seconds.

Average velocity is displacement divided by elapsed time. Calculate its signed value by combining the quotient rule, the subtraction rule and the three measurements.

This is one-dimensional average velocity. Its negative sign records direction. The speed at each instant cannot be determined from the endpoints alone."

/-- Moving from coordinate five to one in two seconds gives average velocity minus two. -/
TheoremDoc PhysicsGame.negative_average_velocity as "negative_average_velocity" in "Speed and motion"

/-- Moving from coordinate five to one in two seconds gives average velocity minus two. -/
Statement negative_average_velocity (start finish : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hstart : start.val = 5) (hfinish : finish.val = 1) (htime : duration.val = 2) :
    ((finish - start) / duration).val = -2 := by
  Hint "Use `rw [← WithDim.val_div_val, WithDim.val_sub, hfinish, hstart, htime]`."
  rw [← WithDim.val_div_val, WithDim.val_sub, hfinish, hstart, htime]
  norm_num

Conclusion "The average velocity is −2 metres per second. Its magnitude is 2 metres per second; the average speed is also 2 only if no extra distance was travelled along the way."


Level 11
Title "Changing the unit"
Introduction "The same physical speed has different numerical values in different units.

Physlib's `DimSpeed` describes a nonnegative speed across unit choices. Applying one to `LTMCTUnitChoices.SI` reads it in metres per second. Unlike the signed real quantities in the previous levels, its values use `NNReal`, the nonnegative reals (also written ℝ≥0).

Physlib already proves the exact conversion for one kilometre per hour. Use that result to establish that it is 5/18 of a metre per second. The notation `⟨5 / 18⟩` wraps that number in the dimension tag."

/-- One kilometre per hour is five eighteenths of a metre per second. -/
TheoremDoc PhysicsGame.kilometer_per_hour_in_si as "kilometer_per_hour_in_si" in "Speed and motion"

/-- One kilometre per hour is five eighteenths of a metre per second. -/
Statement kilometer_per_hour_in_si : DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI = ⟨5 / 18⟩ := by
  Hint "Use `exact DimSpeed.oneKilometerPerHour_in_SI`."
  exact DimSpeed.oneKilometerPerHour_in_SI

Conclusion "The factor is 1000/3600 = 5/18: a kilometre contains 1000 metres and an hour contains 3600 seconds. A unit conversion changes the number, while preserving the physical speed."

NewTheorem DimSpeed.oneKilometerPerHour_in_SI
NewDefinition DimSpeed DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI NNReal


Level 12
Title "Thirty-six kilometres per hour"
Introduction "A cyclist travels at 36 kilometres per hour. Convert this speed to metres per second.

The notation `36 • speed` means scaling the physical quantity by 36. It scales its numerical value in every unit system.

Use `change` to display the same goal as numerical multiplication:

`change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`

This does not assume a conversion factor: it only opens the definitions of scaling and value. Then rewrite using the conversion theorem and finish with `norm_num`."

/-- Thirty-six kilometres per hour is ten metres per second. -/
TheoremDoc PhysicsGame.thirty_six_kmh_in_si as "thirty_six_kmh_in_si" in "Speed and motion"

/-- Thirty-six kilometres per hour is ten metres per second. -/
Statement thirty_six_kmh_in_si :
    (((36 : NNReal) • DimSpeed.oneKilometerPerHour) LTMCTUnitChoices.SI).val = 10 := by
  Hint "Expose the numerical scaling with `change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`."
  change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10
  Hint "Insert the conversion factor using `rw [DimSpeed.oneKilometerPerHour_in_SI]`, then calculate."
  rw [DimSpeed.oneKilometerPerHour_in_SI]
  norm_num

Conclusion "You have checked the dimensions of speed, calculated average speed and signed average velocity, and converted a physical speed between units.

Next we can describe position as a function of time and investigate uniform motion. That will connect these interval calculations to Physlib's trajectory and velocity APIs."


end PhysicsGame
