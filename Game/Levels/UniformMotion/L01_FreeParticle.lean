import Game.Metadata
import Game.Doc.UniformMotion

open ClassicalMechanics

World "UniformMotion"
Level 1
Title "Meet the free particle"

namespace PhysicsGame

Introduction "A free particle is an idealised object with zero net force acting on it. Its mass is positive. We study its motion along a straight line, ignoring its size and internal structure.

Physlib represents the particle with `s : FreeParticle`. This structure stores two fields: `s.mass`, a real number, and `s.mass_pos`, a proof that the mass is positive. The physical condition is $m>0$.

Your first proof is to retrieve that condition. The tactic `exact h` finishes a goal when h already proves it. Here the proof is stored inside the particle itself.

A particle is not its motion. Physlib supplies trajectories separately, and the zero-force equation of motion is a separate proposition. Merely choosing a `FreeParticle` and a trajectory does not prove that the trajectory obeys that equation. We will first study straight-line motions, then connect them to Newton's law in Acceleration."

/-- Free particles have positive mass. -/
TheoremDoc PhysicsGame.free_particle_positive_mass as "free_particle_positive_mass" in "Free particles"

/-- Free particles have positive mass. -/
Statement free_particle_positive_mass (s : FreeParticle) : 0 < s.mass := by
  Hint "The particle stores both a mass and a proof that it is positive."
  Hint (hidden := true) "Use `exact s.mass_pos`."
  exact s.mass_pos

Conclusion "The positive-mass condition is built into the model, so every Physlib free particle supplies this proof. Next we describe a possible motion by giving its position as a function of time."

NewTactic exact
NewDefinition ClassicalMechanics.FreeParticle ClassicalMechanics.FreeParticle.mass
NewTheorem ClassicalMechanics.FreeParticle.mass_pos

end PhysicsGame
