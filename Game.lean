-- Deferred: import Game.Levels.SpeedAndMotion
import Game.Levels.UniformMotion
import Game.Levels.Acceleration
import Game.Levels.MomentumEnergy
import Game.Levels.Thermodynamics

Title "Exploring Physlib"
Introduction "Explore physics through the definitions and theorems of Physlib.
Start with uniform motion: position, displacement and velocity on a straight track.
Then explore acceleration, momentum and kinetic energy, or take the thermal branch.
A separate thermal branch explores absolute temperature, ideal-gas entropy
and isentropic compression.

This game assumes you have completed the Natural Number Game. It introduces
additional Lean tools as they become useful for physics."
Info "Built with Lean4Game and [Physlib](https://github.com/leanprover-community/physlib).
This project is independent of the sibling Quantum Computing Game."
Languages "en"
CaptionShort "Exploring Physlib"
CaptionLong "Explore physics formalised in Physlib, starting with uniform motion."

Dependency UniformMotion → Acceleration
Dependency UniformMotion → Thermodynamics
Dependency Acceleration → MomentumEnergy

MakeGame
