# Optional: units and dimensions — student walkthrough

This reading preview is generated from the authored Lean levels. It includes
all lesson text, goals, hints and new inventory. Hints appear at their
corresponding proof stages in the game. This document is not a proof checker.

## 1. Length has a dimension

Welcome to the optional units and dimensions branch. These lessons explore how Physlib keeps track of physical dimensions; they are not required for the motion or thermal worlds.

A dimension records the kind of quantity we measure. Lengths might be measured in metres or kilometres; both have the same dimension.

Physlib calls the length dimension `Dimension.L𝓭`. The projection `.length` reads its length exponent. For length itself, that exponent is 1.

The library theorem `Dimension.L𝓭_length` says exactly this. Use `exact` to supply it as a proof. You can copy unfamiliar symbols from the goal or inventory.

```lean
Statement length_dimension : Dimension.L𝓭.length = 1 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use the inventory theorem: `exact Dimension.L𝓭_length`.

**After completing the level:** A dimension is different from a unit, and neither is a numerical measurement. We have identified the dimension of length without choosing a metre or a kilometre.

```lean
NewTheorem Dimension.L𝓭_length
NewDefinition Dimension Dimension.length Dimension.L𝓭
```

## 2. Time has its own dimension

A duration also has a dimension. Physlib calls it `Dimension.T𝓭`, and `.time` reads the time exponent.

Prove that a duration has time exponent 1. Find the matching library theorem in the inventory.

These dimensions use Physlib's LTMCT basis: length, time, mass, charge and temperature.

```lean
Statement time_dimension : Dimension.T𝓭.time = 1 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Look for `Dimension.T𝓭_time` in the inventory.

**After completing the level:** Length and time are the two ingredients we need for speed.

```lean
NewTheorem Dimension.T𝓭_time
NewDefinition Dimension.time Dimension.T𝓭
```

## 3. Per second

The word “per” introduces division. In metres per second, time appears in the denominator.

Physlib writes an inverse dimension using `⁻¹`. Its theorem `Dimension.inv_time d` tells us that the time exponent of `d⁻¹` is the negative of the time exponent of `d`.

Use `rw [Dimension.inv_time]`, then the time-dimension theorem from the previous level.

```lean
Statement reciprocal_time_dimension : Dimension.T𝓭⁻¹.time = -1 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- First use `rw [Dimension.inv_time]` to read the exponent of an inverse.
- Now replace `Dimension.T𝓭.time` using `rw [Dimension.T𝓭_time]`.

**After completing the level:** An inverse time has exponent −1. This is the time part of the dimension of speed.

```lean
NewTheorem Dimension.inv_time
```

## 4. The length part of speed

Average speed is distance travelled divided by elapsed time. Its dimension is therefore length multiplied by inverse time:

`Dimension.L𝓭 * Dimension.T𝓭⁻¹`

Multiplying dimensions adds their exponents. The theorem `Dimension.length_mul` expresses that rule for the length exponent.

Use it to open the product. Then use the length exponents of length and inverse time. The inventory includes `neg_zero` and `add_zero` to finish the arithmetic.

```lean
Statement speed_length_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).length = 1 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use `rw [Dimension.length_mul, Dimension.L𝓭_length, Dimension.inv_length, Dimension.T𝓭_length]`.
- The goal is now arithmetic with zero. Use `rw [neg_zero, add_zero]`.

**After completing the level:** Speed has length exponent 1. Doubling a unit of length changes how we write a speed, too.

```lean
NewTheorem Dimension.length_mul Dimension.inv_length Dimension.T𝓭_length neg_zero add_zero
```

## 5. The time part of speed

Now find the time exponent of the same speed dimension.

Use `Dimension.time_mul`. A pure length has time exponent zero; an inverse time has time exponent −1. You have already seen how to combine these rules.

```lean
Statement speed_time_dimension : (Dimension.L𝓭 * Dimension.T𝓭⁻¹).time = -1 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Read the time exponent of the product with `rw [Dimension.time_mul]`.

**After completing the level:** Together, the two exponents give length to the power 1 and time to the power −1: L/T. We can now work with measured quantities.

```lean
NewTheorem Dimension.time_mul Dimension.L𝓭_time zero_add
```

## 6. A quantity with units

A dimension alone has no numerical magnitude. Physlib's `WithDim d ℝ` attaches a dimension `d` to a real numerical value, written `.val`.

Assume a consistent choice of units throughout the calculation: for example, metres for length and seconds for time. Dividing a tagged length by a tagged duration produces a quantity with the speed dimension.

The library theorem `WithDim.val_div_val` relates this division to division of the underlying numbers. It is written in the opposite direction from our goal. A reverse rewrite, `rw [← WithDim.val_div_val]`, will close the goal.

```lean
Statement distance_over_time_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ) :
    (distance / duration).val = distance.val / duration.val := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Rewrite from right to left with `rw [← WithDim.val_div_val]`.

**After completing the level:** Lean keeps the dimension on the quotient while ordinary division computes its value. We use ℝ here, so the same operation can later describe signed velocity.

```lean
NewTheorem WithDim.val_div_val
NewDefinition WithDim WithDim.val
```

## 7. Twenty metres in four seconds

A runner travels 20 metres in 4 seconds. Show that their average speed is 5 metres per second.

The hypotheses give the measured values. First rewrite the quotient using the previous library theorem, then rewrite with `hdistance` and `hduration`.

You now have a numerical equality over the real numbers. The new tactic `norm_num` checks arithmetic such as `20 / 4 = 5`.

Average speed describes the whole interval; it does not assert that the runner moved at constant speed.

```lean
Statement average_speed_example (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hdistance : distance.val = 20) (hduration : duration.val = 4) :
    (distance / duration).val = 5 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expose the numerical division and insert the measurements: `rw [← WithDim.val_div_val, hdistance, hduration]`.
- Use `norm_num` to check the arithmetic.

**After completing the level:** Your first numerical physics calculation used actual Physlib quantities, with their dimensions carried by their types.

## 8. Speed times time

The relation “average speed = distance / duration” also lets us recover the distance by multiplying by the duration.

The duration must be nonzero to cancel it. A physical measurement interval has positive duration, but the weaker hypothesis `htime : duration.val ≠ 0` is enough for this algebraic step.

Rewrite to numerical values, then apply `div_mul_cancel₀` with `htime`. The statement is about numerical values in the same consistent unit choice.

```lean
Statement recover_distance_value (distance : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (htime : duration.val ≠ 0) :
    (distance / duration).val * duration.val = distance.val := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- First use `rw [← WithDim.val_div_val]`.
- The cancellation theorem needs the denominator to be nonzero: `exact div_mul_cancel₀ distance.val htime`.

**After completing the level:** The nonzero condition matters. Lean's division is defined even at zero, so it is our responsibility to state the physical domain where cancellation is valid.

```lean
NewTheorem div_mul_cancel₀
```

## 9. Where did you finish?

Choose an origin and a positive direction along a straight track. Represent position coordinates as tagged lengths in the same unit system.

Displacement is final position minus initial position. It can be negative, unlike distance travelled.

Use `WithDim.val_sub` to show how subtraction acts on the coordinate values. Check the order of its two arguments.

```lean
Statement displacement_value (start finish : WithDim Dimension.L𝓭 ℝ) :
    (finish - start).val = finish.val - start.val := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Keep the arguments in subtraction order: `exact WithDim.val_sub finish start`.

**After completing the level:** Distance travelled counts the whole path. Displacement only compares the endpoints. On a round trip, displacement is zero even when distance travelled is positive.

```lean
NewTheorem WithDim.val_sub
```

## 10. Moving in the negative direction

An object starts at coordinate 5 metres and finishes at coordinate 1 metre after 2 seconds.

Average velocity is displacement divided by elapsed time. Calculate its signed value by combining the quotient rule, the subtraction rule and the three measurements.

This is one-dimensional average velocity. Its negative sign records direction. The speed at each instant cannot be determined from the endpoints alone.

```lean
Statement negative_average_velocity (start finish : WithDim Dimension.L𝓭 ℝ) (duration : WithDim Dimension.T𝓭 ℝ)
    (hstart : start.val = 5) (hfinish : finish.val = 1) (htime : duration.val = 2) :
    ((finish - start) / duration).val = -2 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use `rw [← WithDim.val_div_val, WithDim.val_sub, hfinish, hstart, htime]`.

**After completing the level:** The average velocity is −2 metres per second. Its magnitude is 2 metres per second; the average speed is also 2 only if no extra distance was travelled along the way.

## 11. Changing the unit

The same physical speed has different numerical values in different units.

Physlib's `DimSpeed` describes a nonnegative speed across unit choices. Applying one to `LTMCTUnitChoices.SI` reads it in metres per second. Unlike the signed real quantities in the previous levels, its values use `NNReal`, the nonnegative reals (also written ℝ≥0).

Physlib already proves the exact conversion for one kilometre per hour. Use that result to establish that it is 5/18 of a metre per second. The notation `⟨5 / 18⟩` wraps that number in the dimension tag.

```lean
Statement kilometer_per_hour_in_si : DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI = ⟨5 / 18⟩ := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use `exact DimSpeed.oneKilometerPerHour_in_SI`.

**After completing the level:** The factor is 1000/3600 = 5/18: a kilometre contains 1000 metres and an hour contains 3600 seconds. A unit conversion changes the number, while preserving the physical speed.

```lean
NewTheorem DimSpeed.oneKilometerPerHour_in_SI
NewDefinition DimSpeed DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI NNReal
```

## 12. Thirty-six kilometres per hour

A cyclist travels at 36 kilometres per hour. Convert this speed to metres per second.

The notation `36 • speed` means scaling the physical quantity by 36. It scales its numerical value in every unit system.

Use `change` to display the same goal as numerical multiplication:

`change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`

This does not assume a conversion factor: it only opens the definitions of scaling and value. Then rewrite using the conversion theorem and finish with `norm_num`.

```lean
Statement thirty_six_kmh_in_si :
    (((36 : NNReal) • DimSpeed.oneKilometerPerHour) LTMCTUnitChoices.SI).val = 10 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Expose the numerical scaling with `change (36 : NNReal) * (DimSpeed.oneKilometerPerHour LTMCTUnitChoices.SI).val = 10`.
- Insert the conversion factor using `rw [DimSpeed.oneKilometerPerHour_in_SI]`, then calculate.

**After completing the level:** You have checked the dimensions of speed, calculated average speed and signed average velocity, and converted a physical speed between units.

Next we can describe position as a function of time and investigate uniform motion. That will connect these interval calculations to Physlib's trajectory and velocity APIs.

