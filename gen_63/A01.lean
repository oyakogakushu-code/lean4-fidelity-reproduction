import Lean

theorem a01 (x y : Int) (h : x ≤ y) (k : y ≤ 2) :
    (y - 2)^2 ≤ (x - 2)^2 := by
  have s : 0 ≤ 2 - y := by omega
  have t : 0 ≤ 2 - x := by omega
  have u : 2 - y ≤ 2 - x := by omega
  calc
    (y - 2)^2 = (2 - y) * (2 - y) := by grind
    _ ≤ (2 - x) * (2 - y) := Int.mul_le_mul_of_nonneg_right u s
    _ ≤ (2 - x) * (2 - x) := Int.mul_le_mul_of_nonneg_left u t
    _ = (x - 2)^2 := by grind
