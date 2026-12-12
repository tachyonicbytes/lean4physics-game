import Game.Levels.Thermodynamics.L01_AbsoluteTemperature
import Game.Levels.Thermodynamics.L02_TemperatureChange
import Game.Levels.Thermodynamics.L03_ReferenceEntropy
import Game.Levels.Thermodynamics.L04_ExpansionEntropy
import Game.Levels.Thermodynamics.L05_IsentropicRelation
import Game.Levels.Thermodynamics.L06_ConservedProduct
import Game.Levels.Thermodynamics.L07_SimpleModel
import Game.Levels.Thermodynamics.L08_Compression

World "Thermodynamics"
Title "Temperature and an Ideal Gas"
Introduction "This branch introduces a different physical model: an ideal gas. It approximates a gas by neglecting the particles' own volume and their interactions apart from collisions. We study a macroscopic state, rather than tracking individual particle trajectories.

Begin with absolute temperature, then describe a gas state using internal energy $U$, volume $V$ and amount of gas $N$. The pinned Physlib module represents the ideal-gas model by an entropy function $S(U,V,N)$ and theorems about it; it does not package it in an IdealGas structure. The microscopic picture motivates the model but is not formalised by these exercises.

The temperature type and entropy state coordinates are separate APIs. We use consistent units and positive physical state values. After exploring entropy, the boss asks you to determine the final volume of an isentropic compression, meaning a process with equal initial and final entropy. This branch follows Uniform Motion of a Free Particle; its proofs do not use calculus."
