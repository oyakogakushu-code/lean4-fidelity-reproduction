import Lean

theorem a04 (m n : Nat) (hm : m % 3 = 1) (hn : n % 3 = 2) :
    (m + n) % 3 = 0 ∧ (m * n) % 3 = 2 := by
  constructor
  · omega
  · rw [Nat.mul_mod, hm, hn]
