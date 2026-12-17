import Lean

theorem a02 (a b : Nat) : a - (a - b) = b ↔ b ≤ a := by omega
