import GameApi

/-- `exact h` closes the goal with proof h; use `exact theoremName arguments` for a theorem. -/
TacticDoc exact

/-- `rw [h₁, h₂]` rewrites using equalities in order; `rw [← h]` rewrites backwards. -/
TacticDoc rw

/-- Proves numerical equalities and inequalities after measurements are substituted. -/
TacticDoc norm_num

/-- `change expression` replaces the goal with a definitionally equal form. -/
TacticDoc change

/-- Proves equality by definitions; a preceding rewrite may already close the goal. -/
TacticDoc rfl

/-- Proves polynomial identities; it does not cancel variable denominators. -/
TacticDoc ring

/-- `apply theoremName` leaves the theorem’s assumptions as goals. Supply arguments as needed; use `·` for separate goals. -/
TacticDoc apply

/-- `intro t` chooses an arbitrary t when proving `∀ t, P t`, leaving `P t`. -/
TacticDoc intro

/-- `use value` supplies an existential witness, leaving its property to prove. -/
TacticDoc use

/-- `obtain ⟨v, hv⟩ := h` opens `h : ∃ v, P v`, naming its witness v and proof hv. -/
TacticDoc obtain

/-- `have h : P := by` names an intermediate proof. Indent its proof, then return to the original indentation. -/
TacticDoc «have»

/-- `funext u` reduces function equality `f = g` to `f u = g u` for arbitrary u. -/
TacticDoc funext

/-- Solves linear real/rational arithmetic from existing hypotheses; it does not supply physical laws. -/
TacticDoc linarith
