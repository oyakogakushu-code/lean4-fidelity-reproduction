import Lean

theorem f03 (a b p q : Int) :
    a * (p + 2) + b = q + 2 * a ↔ a * p + b = q := by
  rw [Int.mul_add, Int.mul_comm a 2]
  omega
