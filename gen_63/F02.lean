import Lean

theorem f02 (a b u v : Int) (hu : u < v) (hf : a * v + b ≤ a * u + b) :
    a ≤ 0 := by
  by_cases ha : 0 < a
  · have hi : a * u < a * v := Int.mul_lt_mul_of_pos_left hu ha
    omega
  · omega
