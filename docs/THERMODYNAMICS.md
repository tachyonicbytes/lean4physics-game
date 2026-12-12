# Temperature and an Ideal Gas — student walkthrough

This reading preview is generated from the authored Lean levels. It includes
all lesson text, goals, hints and new inventory. Hints appear at their
corresponding proof stages in the game. This document is not a proof checker.

This world branches directly from Uniform motion. The temperature type and
ideal-gas entropy coordinates are separate APIs; quantities use consistent units.

## 1. Absolute temperature

Thermodynamics studies thermal states, energy and processes. Start with Physlib's `Temperature`, which wraps a nonnegative real number in a chosen absolute temperature scale.

$$
T=300\ \mathrm{K}.
$$

The notation `ℝ≥0` means nonnegative real numbers. `Temperature.ofNNReal` constructs a temperature from one; `.val` reads its nonnegative value. Choose kelvin consistently here and check the value of 300 K using the library theorem.

Zero represents absolute zero. This representation does not imply that any physical cooling process can reach it. Celsius readings need an offset before becoming absolute temperatures; −10 °C is not a negative absolute temperature.

```lean
Statement absolute_temperature_value  : (Temperature.ofNNReal 300).val = 300 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- The constructor and value theorem fit together directly.

<details>
<summary>Optional fallback hints</summary>

- Use `exact Temperature.ofNNReal_val 300`.

</details>

**After completing the level:** A temperature reading depends on a chosen scale. This type uses absolute scales with zero at absolute zero; Celsius is not represented by simply storing its numerical reading.

```lean
NewDefinition Temperature Temperature.val Temperature.ofNNReal NNReal
NewTheorem Temperature.ofNNReal_val
```

## 2. A temperature rise

An object starts at 300 K and finishes at 350 K. Find the temperature rise by subtracting the initial reading from the final reading.

$$
\Delta T=350\ \mathrm{K}-300\ \mathrm{K}=50\ \mathrm{K}.
$$

Writing `(T : ℝ)` views a Physlib temperature as an ordinary real number so we can subtract. Temperature rises can have either sign even though absolute temperature readings are nonnegative. Kelvin and Celsius temperature differences have the same numerical size.

A rise of 50 K is not an amount of heat. Relating transferred energy to temperature change would also require a material model, such as a heat capacity.

```lean
Statement temperature_rise (cold hot : Temperature) (hcold : (cold : ℝ) = 300)
    (hhot : (hot : ℝ) = 350) : (hot : ℝ) - (cold : ℝ) = 50 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Insert the two absolute readings, then subtract.

<details>
<summary>Optional fallback hints</summary>

- Use `rw [hhot, hcold]` followed by `norm_num`.

</details>

**After completing the level:** The temperature rise is 50 K. This calculation describes a change of state without asserting how much energy was transferred.

## 3. Entropy at a reference state

Now describe an ideal-gas state. The variables are macroscopic: $U$ is internal energy, $V$ is volume, and $N$ is the amount of gas. Physical states and reference scales are positive. We will compare states at fixed $N$, with equal entropy when a process is isentropic.

Physlib represents this model through an entropy function, not an IdealGas structure. Its function is `entropy c R s₀ U₀ V₀ N₀ U V N`. R is the matching gas constant; c is a dimensionless model parameter. The reference constants U₀, V₀, N₀ and s₀ fix the entropy convention.

$$
\begin{aligned}
S(U,V,N)={}&Ns_0+NR\Bigl[c\ln(U/U_0)\\ %
&\qquad+\ln(V/V_0)\\ %
&\qquad-(c+1)\ln(N/N_0)\Bigr].
\end{aligned}
$$

This is the entropy formula represented by Physlib. You need not develop logarithms: `Real.log` is the natural logarithm, and `Real.log_one` says $\ln 1=0$.

Choose consistent units so the positive reference values U₀, V₀ and N₀ are all 1. At the reference state $U=V=N=1$, every ratio is 1. Prove that the entropy is s₀. `norm_num [entropy, Real.log_one]` opens the supplied formula and calculates.

```lean
Statement reference_state_entropy (c R s₀ : ℝ) : entropy c R s₀ 1 1 1 1 1 1 = s₀ := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Open the entropy formula: all three logarithms are log(1).

<details>
<summary>Optional fallback hints</summary>

- Use `norm_num [entropy, Real.log_one]`.

</details>

**After completing the level:** The reference value s₀ sets the entropy convention for this normalised amount of gas. The ratios inside the logarithms compare like quantities, so they are dimensionless.

```lean
NewDefinition entropy Real.log
NewTheorem Real.log_one
```

## 4. Expansion at fixed internal energy

Compare two ideal-gas equilibrium states with U = N = 1. Keep all reference values at 1 and double the volume from 1 to 2.

$$
\Delta S=R\ln 2.
$$

Subtract the initial entropy from the final entropy. The result should be $R\ln 2$: only the volume term changes. Again use `norm_num` with the entropy formula and log(1) rule.

For the physical model R is positive, so this is a positive entropy change. This comparison alone does not specify a path, heat transfer or work. In the ideal-gas model a free expansion of an isolated gas can have this combination of fixed internal energy and increasing entropy; it is not an isentropic expansion.

```lean
Statement expansion_entropy_change (c R s₀ : ℝ) :
    entropy c R s₀ 1 1 1 1 2 1 - entropy c R s₀ 1 1 1 1 1 1 =
      R * Real.log 2 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Both states share their energy and amount terms. Expand the formulas and simplify log(1).

<details>
<summary>Optional fallback hints</summary>

- Use `norm_num [entropy, Real.log_one]`.

</details>

**After completing the level:** Entropy changes by $R\ln 2$ in this comparison. Entropy and internal energy are distinct state quantities: one can change while the other stays fixed.

## 5. Equal entropy constrains the states

An isentropic process keeps entropy constant. A reversible adiabatic process is an important example. Adiabatic means no heat transfer; that condition alone does not ensure constant entropy for an irreversible process.

$$
c\ln\!\left(\frac{U_a}{U_b}\right)+\ln\!\left(\frac{V_a}{V_b}\right)=0.
$$

The hypothesis hS says that the two states have equal entropy at the same N. Physlib's `adiabatic_relation_log` turns it into c*log(Ua/Ub) + log(Va/Vb) = 0.

All energy and volume values, the amount N, the reference energy and volume, and R carry explicit positivity hypotheses. Pass them to the theorem in their displayed order, then hS. The reference amount N₀ is unchanged on both sides; physical use also chooses it positive, though this library implication does not need that hypothesis.

This level uses a provided thermodynamic theorem. You do not need to manipulate logarithms yourself.

```lean
Statement isentropic_log_relation (c R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy c R s₀ U₀ V₀ N₀ Ua Va N =
      entropy c R s₀ U₀ V₀ N₀ Ub Vb N) : c * Real.log (Ua / Ub) + Real.log (Va / Vb) = 0 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Apply the library result with the eight positivity proofs, then the equal-entropy proof.

<details>
<summary>Optional fallback hints</summary>

- Use `exact adiabatic_relation_log hUa hUb hVa hVb hN hU₀ hV₀ hR hS`.

</details>

**After completing the level:** Equal entropy couples internal energy and volume. The equation is a relation between two states, with the amount of gas held fixed.

```lean
NewTheorem adiabatic_relation_log
```

## 6. A conserved energy-volume product

Physlib also expresses the same equal-entropy relation without logarithms: Ua^c * Va = Ub^c * Vb.

$$
U_a^c V_a=U_b^c V_b.
$$

Here c is a real number. Lean writes the real power using `Real.rpow`; the notation `Ua ^ c` chooses it because c has type ℝ. Positive energies make these real powers suitable for the thermodynamic model.

Use `adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb` with the same hypotheses as before. Its name is long, but the proof has the same structure: positive state data plus equal entropy imply a relation between the two states.

```lean
Statement isentropic_energy_volume (c R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy c R s₀ U₀ V₀ N₀ Ua Va N =
      entropy c R s₀ U₀ V₀ N₀ Ub Vb N) : Ua ^ c * Va = Ub ^ c * Vb := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- The conserved-product theorem takes the same arguments as the logarithmic theorem.

<details>
<summary>Optional fallback hints</summary>

- Use `exact adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb hUa hUb hVa hVb hN hU₀ hV₀ hR hS`.

</details>

**After completing the level:** The product U^c * V is the same at the two isentropic states. This is the actual invariant proved by the pinned Physlib model; it is not yet a statement about pressure or a complete heat-engine cycle.

```lean
NewDefinition Real.rpow
NewTheorem adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb
```

## 7. The case c = 1

Specialise the previous result to the model parameter $c=1$. The real first power simplifies, leaving $U_aV_a=U_bV_b$.

$$
c=1\quad\Longrightarrow\quad U_aV_a=U_bV_b.
$$

The tactic `have h := ...` names an intermediate result. Obtain h from your earned `PhysicsGame.isentropic_energy_volume`, passing 1 for c and then the remaining parameters and hypotheses. `norm_num at h` simplifies its real first powers; `exact h` finishes.

This $c=1$ case is a deliberately simple parameter choice, not a universal value for every gas. For the numerical challenge next, `linarith` combines real arithmetic equalities and inequalities. For example, from a hypothesis `h : 2 * x = 10` it can prove `x = 5`. It solves the arithmetic after the physical invariant has been supplied.

```lean
Statement isentropic_c_one (R s₀ U₀ V₀ N₀ Ua Ub Va Vb N : ℝ)
    (hUa : 0 < Ua) (hUb : 0 < Ub) (hVa : 0 < Va) (hVb : 0 < Vb)
    (hN : 0 < N) (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy 1 R s₀ U₀ V₀ N₀ Ua Va N =
      entropy 1 R s₀ U₀ V₀ N₀ Ub Vb N) : Ua * Va = Ub * Vb := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Name the preceding conserved-product result at c = 1, then simplify the powers in that fact.

<details>
<summary>Optional fallback hints</summary>

- Use `have h := PhysicsGame.isentropic_energy_volume 1 R s₀ U₀ V₀ N₀ Ua Ub Va Vb N hUa hUb hVa hVb hN hU₀ hV₀ hR hS`, then `norm_num at h` and `exact h`.

</details>

**After completing the level:** For this model parameter, the invariant is $UV$. Reusing the earlier theorem keeps its equal-entropy and positivity assumptions visible.

```lean
NewTactic «have» linarith
```

## 8. Boss: compress an ideal gas

An ideal gas undergoes an isentropic compression in the model with $c=1$. The initial internal energy is $U_a=2$ and volume is $V_a=8$; the final internal energy is $U_b=4$. All values use fixed consistent units. Determine the final volume $V_b$.

$$
U_a=2,\quad V_a=8,\quad U_b=4,\quad S_a=S_b.
$$

Find an invariant from the preceding lessons that connects these states, then solve for the unknown volume. You already have the physical relation and arithmetic tools you need. Known positive numerical values can be certified with `(by norm_num)` when applying your earlier theorem.

Equal entropy is an explicit assumption about this process. The endpoint numbers alone do not establish it, and an adiabatic process need not be isentropic if it is irreversible.

```lean
Statement isentropic_compression_volume (R s₀ U₀ V₀ N₀ N Vb : ℝ) (hVb : 0 < Vb) (hN : 0 < N)
    (hU₀ : 0 < U₀) (hV₀ : 0 < V₀) (hR : 0 < R)
    (hS : entropy 1 R s₀ U₀ V₀ N₀ 2 8 N =
      entropy 1 R s₀ U₀ V₀ N₀ 4 Vb N) : Vb = 4 := by
  -- Your proof
```

**Goal hints (shown at the corresponding proof stage):**

- Use the c = 1 invariant to obtain a linear equation for Vb, then solve it.

<details>
<summary>Optional fallback hints</summary>

- Use `have h := PhysicsGame.isentropic_c_one R s₀ U₀ V₀ N₀ 2 4 8 Vb N (by norm_num) (by norm_num) (by norm_num) hVb hN hU₀ hV₀ hR hS`, then `linarith`.

</details>

**After completing the level:** The volume falls from 8 to 4 as internal energy doubles from 2 to 4, while $UV$ stays 16. You have now explored absolute temperature, entropy changes and a genuine thermodynamic invariant using Physlib.

