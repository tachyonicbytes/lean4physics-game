import Game.Levels.UniformMotion.L01_FreeParticle
import Game.Levels.UniformMotion.L02_Position
import Game.Levels.UniformMotion.L03_Displacement
import Game.Levels.UniformMotion.L04_AverageVelocity
import Game.Levels.UniformMotion.L05_AtRest
import Game.Levels.UniformMotion.L06_LinearVelocity
import Game.Levels.UniformMotion.L07_Uniform
import Game.Levels.UniformMotion.L08_RestIsUniform
import Game.Levels.UniformMotion.L09_AverageMeetsInstant

World "UniformMotion"
Title "Uniform Motion of a Free Particle"
Introduction "Meet Physlib's free-particle model, then describe its motion along a straight line. The model stores a positive mass; its trajectory and equation of motion are supplied separately.

For uniform motion, equal time intervals give equal displacements. In a chosen coordinate system the position law is $x(t)=x_0+vt$. We use metres and seconds throughout. The final boss connects interval averages to instantaneous velocity.

Start here after the Natural Number Game. We introduce the Lean tools you need, and supply the calculus fact for a straight line. Acceleration will later connect these motions to the zero-force equation of motion."
