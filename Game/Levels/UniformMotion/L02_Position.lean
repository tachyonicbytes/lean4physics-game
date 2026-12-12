import Game.Metadata
import Game.Doc.UniformMotion

open ClassicalMechanics

World "UniformMotion"
Level 2
Title "Position is a function"

namespace PhysicsGame

Introduction "Welcome! We begin with an object moving along a straight track at a steady velocity. Describe its position at every instant using Physlib's `FreeParticle.Trajectory`, an abbreviation for `Time → ℝ`. A function `q` assigns a position coordinate `q t` to an instant `t`.

$$
x(t)=2+3t,\\qquad x(4)=14.
$$

Choose a time origin, a position origin, positive directions and consistent units: seconds and metres in this example. We use `t.val` as the time coordinate in those choices. This coordinate API leaves units implicit, so keep the same units throughout.

The hypothesis `hpos : ∀ u, q u = 2 + 3 * u.val` says that at every instant the position is 2 plus 3 times the time coordinate. Here 2 is the initial position in metres and 3 is the velocity coefficient in metres per second.

Find the position when the time coordinate is 4. `rw [hpos, htime]` replaces the position with the motion law and inserts the time. Then `norm_num` checks the arithmetic. The inventory on the right explains each tactic."

/-- The trajectory reaches position fourteen at time four. -/
TheoremDoc PhysicsGame.position_on_a_line as "position_on_a_line" in "Uniform motion"

/-- The trajectory reaches position fourteen at time four. -/
Statement position_on_a_line (q : FreeParticle.Trajectory) (t : Time)
    (hpos : ∀ u, q u = 2 + 3 * u.val) (htime : t.val = 4) : q t = 14 := by
  Hint "Use the motion law at the instant in the goal, then insert the time coordinate."
  Hint (hidden := true) "Try `rw [hpos, htime]`, then `norm_num`."
  rw [hpos, htime]
  norm_num

Conclusion "The trajectory tells us where the object is, rather than only how far it travelled. The coefficient 3 suggests a constant rate of motion; later in this world we will verify it with Physlib's velocity definition.

The familiar `rfl` tactic is also available in this world. A rewrite or calculation may finish a goal without a final `rfl`."

NewTactic rw norm_num rfl
NewDefinition Time Time.val ClassicalMechanics.FreeParticle.Trajectory

end PhysicsGame
