import Lean

theorem f04 (a b k : Int) :
    (a * (k + 1) + b) - (a * k + b) = a ∧
    (a * (k - 1) + b) - (a * k + b) = -a := by
  rw [Int.mul_add, Int.mul_sub, Int.mul_one]
  omega
