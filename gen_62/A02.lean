import Lean

theorem result (a b : Nat) : a-(a-b)=b ↔ b≤a := by omega
