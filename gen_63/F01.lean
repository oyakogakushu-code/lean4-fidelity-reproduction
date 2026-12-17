import Lean

theorem f01 (a b u v : Int) :
    (a * (u + v) + b) + (a * 0 + b) = (a * u + b) + (a * v + b) := by
  rw [Int.mul_add, Int.mul_zero]
  omega
