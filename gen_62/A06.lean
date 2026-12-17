import Lean

theorem result : ¬ (∀ a b c : Nat, (a-b)-c=a-(b-c)) := by
  intro h
  have := h 2 1 1
  omega
