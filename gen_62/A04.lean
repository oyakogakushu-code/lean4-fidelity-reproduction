import Lean

theorem result (m n : Nat) (h : m%3=1) (k : n%3=2) : (m+n)%3=0 ∧ (m*n)%3=2 := by
  constructor
  · omega
  · rw [Nat.mul_mod, h, k]
