import Lean

theorem a06 : ¬ (∀ a b c : Nat, (a - b) - c = a - (b - c)) := by
  intro h
  have k := h 2 1 1
  omega
