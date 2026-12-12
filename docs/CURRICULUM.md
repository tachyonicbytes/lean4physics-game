# Curriculum scope

Status: first design pass, 2026-12-10. The user approved a high-school physics
progression, with separate worlds inside one game. The requested opening
prototype now includes the four-world, 33-level sequence described below.
The audience has completed at least the Natural Number Game.

The subject order follows familiar school physics. The implementation follows
actual Physlib definitions and results. School topic coverage and library coverage
are different: the table below records where the latter supports the former.
This is a scoped roadmap, not a claim that the entire school syllabus is already
formalised or that all future worlds are implemented.

## Current playable sequence — 2026-12-12

The game now has 33 playable levels in four worlds. Physics explanations use
LaTeX, while code examples retain literal Lean syntax. Each world has a final
boss combining earlier tools, with optional fallback hints and no new inventory.

| World | Levels | Physical model and boss |
|---|---:|---|
| Uniform Motion of a Free Particle | 9 | Start with the particle's positive mass, distinguish it from a trajectory, then show that every interval average agrees with instantaneous velocity for an affine motion. |
| Acceleration | 8 | Continue with the same particle. Learn the zero-force equation of motion and the smooth zero-acceleration converse, then combine them to derive constant velocity. |
| Momentum and kinetic energy | 8 | Calculate values, compare reversal/scaling, and open existential velocity claims. The boss combines the Acceleration result with the energy formula to prove conservation. |
| Temperature and an Ideal Gas | 8 | Introduce the gas and its macroscopic state, then study the library's entropy function. The boss determines the volume after an isentropic compression. |

UniformMotion is the sole root. Its branches lead to Acceleration and
Thermodynamics; Acceleration leads to MomentumEnergy. The 12 SpeedAndMotion
lessons remain in source but are not imported, unlocked or playable. No optics
replacement has been added. Each world needs a clear model, not necessarily a
new structure: the mechanics worlds deliberately share FreeParticle. The pinned
ideal-gas API supplies a function and theorems rather than an IdealGas structure.

The first lesson retrieves `s.mass_pos`. Multiple-goal bullets and `Eq.trans`
are introduced before the uniform-motion boss. `obtain` is introduced before the
energy boss; `linarith` is introduced before the compression boss. A boss does
not introduce its own required tactics or theorem inventory.

Earlier scope notes below describe the preceding prototype. Their counts,
optional-world placement and boss proofs are superseded by this current sequence.

## Starting world: uniform motion

**Uniform motion** is the eight-level entry point after the Natural Number Game.
The lessons introduce the Lean tools needed along the way:

| Level | Physics | Lean practice |
|---|---|---|
| 1. Position is a function | Evaluate q(t) = 2 + 3t | Specialise a motion law and calculate |
| 2. The origin cancels | Displacement = v × elapsed time | Rewrite and check polynomial algebra with `ring` |
| 3. The same average on every interval | Average velocity is v for nonzero intervals | Reuse the earlier displacement theorem and cancel |
| 4. Instantaneous velocity at rest | Constant position has zero derivative | Open Physlib's velocity definition and use its constant derivative theorem |
| 5. A straight line has constant slope | Affine motion has instantaneous velocity v | Apply Physlib's real/time derivative bridge to a supplied calculus certificate |
| 6. At every instant | Velocity is v for all time | Introduce an arbitrary instant and reuse the previous result |
| 7. Zero is a constant velocity | Rest is a special case | Supply an existential witness, then prove a universal claim |
| 8. Average and instantaneous agree | Unify interval and derivative descriptions | Combine earlier results and discharge multiple assumptions |

This world introduces the derivative as a rate of change, not a theory of limits.
`Game/Support/UniformMotion.lean` supplies only a pure real affine-derivative
certificate. Trajectories, time derivatives and velocity are Physlib's actual
objects; the exercise results are proved in their level files. Levels that reuse
earlier results explicitly import those earlier level modules, while the world
aggregator lists all eight levels once in order.

The new mathematical/tactic vocabulary is `ring`, `HasDerivAt`, `apply`, `intro`,
and `use`; the familiar `rfl` is available too. Units and origins are explained
as implicit choices in the coordinate API. Full solutions are fallback hints;
visible hints give the immediate strategy. See the
[student walkthrough](UNIFORM_MOTION.md).

## Third playable slice: acceleration

**Acceleration** adds six levels, completing the opening mechanics branch.
The later request for thermodynamics is implemented below.

| Level | Physics | Lean practice |
|---|---|---|
| 1. Velocity changes | Signed average acceleration from endpoint data | Rewrite measurements and calculate −2 m/s² |
| 2. A linear velocity law | Average acceleration equals the velocity slope | Prove a local numerator identity with `have`, then cancel |
| 3. From values to a function | Pointwise velocity law as a function equality | Use `funext` |
| 4. Differentiate velocity | Affine velocity gives constant acceleration | Reuse the earned function equality and derivative bridge |
| 5. Uniform motion has zero acceleration | Differentiate the constant velocity of an affine trajectory | Combine a local function equality with the earlier velocity theorem |
| 6. Zero acceleration implies constant velocity | Converse for twice continuously differentiable trajectories | Apply Physlib's theorem with its regularity hypothesis |

This world stays within the already audited FreeParticle/Time API. It adds no
physics definitions, calculus support lemmas or Physlib imports. Constant
acceleration is proved under an explicit velocity-law hypothesis; no quadratic
position construction or equation of motion is assumed. The final theorem keeps
`ContDiff ℝ 2 q`, because a total derivative operator needs regularity for this
converse. Strategy hints remain visible, with full proofs in optional fallback
hints. See the [student walkthrough](ACCELERATION.md).

## Thermal branch: temperature and thermodynamics

At the user's request to broaden the game beyond kinematics, a fourth world adds
eight levels after Uniform motion. Its proofs do not use calculus.

| Level | Physics | Lean practice |
|---|---|---|
| 1. Absolute temperature | Nonnegative readings on an absolute scale | Apply Physlib's constructor/value theorem |
| 2. A temperature rise | Temperature difference versus transferred heat | Rewrite readings and calculate |
| 3. Entropy at a reference state | Ideal-gas entropy and dimensionless reference ratios | Unfold a supplied formula with `norm_num` and log(1) = 0 |
| 4. Expansion at fixed internal energy | Entropy change R log(2) when volume doubles | Simplify two state entropies |
| 5. Equal entropy constrains the states | Isentropic relation at fixed amount of gas | Apply the library theorem with its positivity assumptions |
| 6. A conserved energy-volume product | U^c V is invariant between equal-entropy states | Use Physlib's real-power conserved relation |
| 7. The case c = 1 | Specialise the model parameter | Name and simplify an earned theorem with `have` |
| 8. A worked compression | Doubling U halves V in this c = 1 example | Reuse the invariant and solve with `linarith` |

Narrow imports are `Physlib.Thermodynamics.Temperature.Basic` and
`Physlib.Thermodynamics.IdealGas.Basic`. There are no local physics definitions
or supplied exercise answers. The temperature representation and gas entropy
coordinates remain separate APIs. This is a genuine entropy/process world,
not solely a units tour, but does not claim a first-law, heat-capacity or heat-engine
sequence. Isentropic means equal entropy; adiabatic alone does not guarantee it
for irreversible processes. The final c = 1 case is an illustrative parameter
choice, not a universal gas value. Read the [student walkthrough](THERMODYNAMICS.md).

## Momentum and kinetic energy

Eight levels follow Acceleration, using the same cached FreeParticle module.
No extra Physlib imports, local physics definitions, or support lemmas are added.

| Level | Physics | Lean practice |
|---|---|---|
| 1. Mass times velocity | p = m v; 2 kg at 3 m/s gives 6 kg m/s | Expand a Physlib definition, rewrite measurements, calculate |
| 2. Momentum has a direction | Negative velocity gives negative momentum | Keep the sign in a numerical calculation |
| 3. Energy of motion | E = (1/2) m v squared; 9 J in the same example | Expand the energy definition and evaluate a square |
| 4. Reverse direction, keep the energy | Opposite velocities have equal energy | Rewrite two definitions and a velocity relation; use ring |
| 5. Double velocity, double momentum | Momentum is linear in velocity | Prove a general scaling identity |
| 6. Double velocity, four times the energy | Kinetic energy is quadratic in velocity | Prove the factor-four identity |
| 7. Constant velocity, conserved momentum | One momentum value works at every instant | Supply a witness, introduce time, rewrite |
| 8. Energy conservation from the equation of motion | Free-particle dynamics plus smoothness gives conserved energy | Apply the library conservation theorem with both assumptions |

The first six levels compare values at an instant; they do not assert an equation
of motion or a process that changes velocity. Level 7 assumes constant velocity.
Level 8 explicitly requires `∀ t, s.NewtonsSecondLaw q t` and `ContDiff ℝ 2 q`.
Here Newton's law means mass times acceleration is zero, not a general applied-force
model. Physlib supplies positive mass in the particle structure. Units remain
implicit but consistently chosen as kilograms, metres and seconds. No diagrams
or new tactics are introduced. See the [student walkthrough](MOMENTUM_ENERGY.md).

## Mechanics: following milestones

After reviewing the five-world prototype, possible later milestones are below. The suggested
sizes are authoring budgets, to be adjusted by playtesting.

| World | Suggested size | Learning outcome | Library foundation and work remaining |
|---|---:|---|---|
| Uniform motion | 8 implemented | Read a position function; relate constant velocity to displacement | `FreeParticle.Trajectory`, `FreeParticle.velocity`, `Time.deriv_const`, and `Time.deriv_eq_of_hasDerivAt`, with a pure real affine-derivative certificate. |
| Acceleration | 6 implemented | Interpret changing velocity and zero acceleration | `Time.deriv`, `FreeParticle.velocity_const_of_zero_acc`; affine velocity is an explicit hypothesis, and the zero-acceleration converse requires smoothness. |
| Forces and Newton's laws | 8–10 | Use mass, net force and the equation of motion | `Force`, `InternalForce.reverse`, `netForce`, `NewtonianSystem`. Frames and finite collections need a teaching bridge; do not make students construct those structures immediately. |
| Momentum and kinetic energy | 8 implemented | Calculate momentum and kinetic energy; compare velocity scaling; establish conservation | Uses the existing free-particle definitions and `kineticEnergy_conserved`. System energy, power, work and collisions remain outside this world. |

Prefer using a given Physlib object and proving an accessible consequence.
Keep mathematical support lemmas answer-free and clearly separate from exercise
statements. Do not introduce local replacements for Physlib trajectories,
particles, forces, dimensions, or physical laws.

The free-particle module and the reference-frame particle module are different
APIs. A bridge between them is not assumed. Choose one deliberately for each
world and explain any transition. Their coordinate-based mechanics also does
not automatically inherit the unit-independent `DimSpeed` representation used
for conversions in the optional units and dimensions world.

## Later levelsets and coverage constraints

| Area / candidate worlds | Evidence at the pinned revision | Scope decision |
|---|---|---|
| Temperature and thermal units | `Temperature`, `Temperature.ofNNReal`, absolute temperature units, and inverse-temperature results | Absolute temperature and temperature changes are implemented in the thermal world. Further unit/inverse-temperature lessons remain possible. Celsius offsets are not ordinary scaling. |
| Ideal gases and thermal processes | `entropy`, `adiabatic_relation_log`, `adiabatic_relation_UaUbVaVb`, `adiabatic_relation_Ua_mul_Va_eq_Ub_mul_Vb` | The thermal world now introduces the entropy formula and uses its equal-entropy relation and conserved product, keeping positive-state assumptions explicit. A broader elementary PV=nRT → heat/work → heat-engine sequence still needs a bridge. |
| Charge, fields and magnetism | Charge units, field and potential definitions, Maxwell equations, infinite-wire and coil developments | Library coverage is substantial but mathematically advanced. A charge/unit introduction is much easier than a Maxwell-equation world. |
| DC circuits | No elementary Ohm/Kirchhoff resistor-network API was identified in the pinned file inventory or inspected electromagnetism modules | Keep as a planned school topic with an upstream coverage gap. Do not quietly implement a separate local circuit library. |
| Oscillations | Harmonic oscillator definitions, frequency, energies, equations of motion and conservation; damped oscillator and pendulum developments | Strong candidate after mechanics. Start with oscillator parameters and energy before proving properties of differential equations. |
| Waves and sound | Classical wave-equation and harmonic-wave modules | Wave examples are available; an elementary acoustics sequence still needs an API audit. |
| Light and optics | Working `Frequency` and `Wavelength` modules, `Wavelength.ofFrequency_mul`, and conversion round trips | A frequency–wavelength world is feasible. `Optics.Basic` is a placeholder, but that does not make the other optics modules placeholders. No elementary lens/ray-optics sequence was identified. |
| Relativity | Lorentz-group/spacetime modules and special-relativity proper-time and twin-paradox modules in the tree | Defer detailed scoping until the mechanics foundation is playable; these APIs have greater prerequisites. |
| Quantum and atomic physics | Blackbody, hydrogen, oscillator and square-well developments in the tree | Later standalone worlds; inspect individual statements and distinguish definitions from proved physical consequences before authoring. |
| Nuclear physics | No introductory decay/half-life/fission sequence mapped in this pass | Deferred; no coverage promise. |

Thermal physics and electricity are separate branches after the relevant
mechanics and mathematical prerequisites. Oscillations lead into waves and
optics. The graph starts at UniformMotion, with branches to Acceleration, Thermodynamics
and the optional SpeedAndMotion world. Acceleration leads to MomentumEnergy.
The game displays five implemented worlds with 42 levels. Later edges can be added if requested.

Stable `Physlib` modules are the default target. Some API maps reference
`PhyslibAlpha` results; those references are evidence of work in progress, not
a reason to present the result as part of the stable API.

## Clarifying the electricity coverage

“Lacks an electric API” would be too broad. At the pinned revision Physlib has
charge units, electric and magnetic fields and potentials, Maxwell equations,
and infinite-wire and circular-coil developments. A world exploring electricity
or electromagnetism can use those definitions and theorems directly.

The narrower gap identified in the pinned file inventory and inspected sources
is a ready introductory DC resistor-network API: Ohm's law as a resistor model,
series/parallel resistance, and Kirchhoff's circuit laws with circuit components
and connections. No claim is made that every declaration at every revision was
searched exhaustively. An “API” here means the definitions and proved theorems
that exercises can apply; the issue is the availability of that school-level
circuit model, not whether Lean can express V = I R.

Related Alpha work does exist: [PR #1706](https://github.com/leanprover-community/physlib/pull/1706)
added charge conservation on a box and a steady thin-wire junction. The
[review discussion](https://github.com/leanprover-community/physlib/pull/1706#issuecomment-5939686880)
explicitly distinguishes those results from a general lumped-element circuit
model. The [wire-junction module](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/PhyslibAlpha/Electromagnetism/TemperedDistributional/WireJunction.lean)
is present at the pinned revision in PhyslibAlpha, not core Physlib.

The existing field theories have more mathematical prerequisites than ordinary
resistor calculations. Circuit lessons would need a separate model/library plan;
they are not interchangeable with the Maxwell-equation modules. The game's
policy remains to use actual Physlib objects rather than quietly invent local
physics definitions.

## Source audit

All links below refer to the project's pinned commit
`d0fd66544a9d230412656f15c2f90395c37bba67`, not a moving branch.
The repository tree was inspected for topic coverage, followed by selected
source files and API maps. This is not a line-by-line review of all Physlib.

- [Dimension algebra](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Units/Dimension.lean)
  and [the LTMCT generators](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Units/LTMCTDimensionBase.lean).
- [Tagged quantities, arithmetic and casts](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Units/WithDim/Basic.lean)
  and [physical speeds and conversions](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Units/WithDim/Speed.lean).
- [Free particle](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/FreeParticle/Basic.lean),
  [frame-based particles](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/PointParticle/Basic.lean),
  [forces](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/Force.lean), and
  [Newtonian-system API map](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/PointParticle/NewtonianSystem/API-map.md).
- [Harmonic oscillator](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/HarmonicOscillator/Basic.lean)
  and [harmonic waves](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/ClassicalMechanics/WaveEquation/HarmonicWave.lean).
- [Temperature](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Thermodynamics/Temperature/Basic.lean),
  [temperature units](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Thermodynamics/Temperature/TemperatureUnits.lean),
  and [ideal gas entropy and adiabatic relations](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Thermodynamics/IdealGas/Basic.lean).
- [Maxwell equations](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Electromagnetism/ThreeDimension/MaxwellEquations.lean)
  and [an infinite wire](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Electromagnetism/Current/InfiniteWire.lean).
- [Frequency](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Optics/Frequency.lean)
  and [wavelength](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Optics/Wavelength.lean).

- [Maxwell's equations](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Electromagnetism/ThreeDimension/MaxwellEquations.lean),
  [charge units](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Electromagnetism/Charge/ChargeUnit.lean),
  and [the infinite-wire development](https://github.com/leanprover-community/physlib/blob/d0fd66544a9d230412656f15c2f90395c37bba67/Physlib/Electromagnetism/Current/InfiniteWire.lean).

`Physlib.Units.Examples` was read as design context but is deliberately not
imported: its module documentation asks downstream modules not to import it.
No local physics definitions were copied out of that examples module.

## Deferred units source

**Optional: units and dimensions** contains the original 12 SpeedAndMotion levels.
This source is preserved for a later course section and is currently disabled.
The first five establish the dimensions needed for speed; the remaining seven
work with measured quantities, average speed, displacement, signed average
velocity, and unit conversion. No calculus is required.

| Level | Physics | Lean practice |
|---|---|---|
| 1. Length has a dimension | Dimension versus unit versus value | Find and apply a library theorem |
| 2. Time has its own dimension | The time exponent | Apply a second library result |
| 3. Per second | Inverse dimensions and negative exponents | Chain two rewrites |
| 4. The length part of speed | Length exponent of L/T | Combine exponent rules and zero identities |
| 5. The time part of speed | Time exponent of L/T | Reuse the same reasoning |
| 6. A quantity with units | Tagged real measurements | Reverse a library equality |
| 7. Twenty metres in four seconds | Average speed, not necessarily constant speed | Rewrite measurements; calculate with `norm_num` |
| 8. Speed times time | Recover distance, requiring a nonzero duration | Apply a cancellation theorem with its hypothesis |
| 9. Where did you finish? | Displacement versus distance travelled | Subtract position coordinates in order |
| 10. Moving in the negative direction | One-dimensional average velocity | Combine subtraction and division |
| 11. Changing the unit | A physical speed across unit choices | Apply Physlib's exact km/h conversion |
| 12. Thirty-six kilometres per hour | 36 km/h = 10 m/s | Expose scaling with `change`; reuse conversion |

The tactics `exact`, `rw`, `norm_num`, and `change` are now introduced in Uniform motion and reviewed here.
All inventory items have explicit documentation, every exercise has a name, and
each level has an introduction, an actionable hint, and a conclusion.

The first ten levels use `WithDim` real values in a fixed, consistent unit
choice. In the first speed calculation, distance is nonnegative and duration
positive because the supplied values are 20 and 4. Signed displacement is used
only when teaching average velocity. The last two levels introduce `DimSpeed`,
whose nonnegative values transform consistently across unit choices.

The world ends at interval calculations. It does not yet introduce trajectories,
instantaneous velocity, or a proof that motion is uniform. See the
[student walkthrough](FIRST_WORLD.md) for all lesson text and goals.

