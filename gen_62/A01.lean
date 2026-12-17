import Lean

theorem result (x y : Int) (h : x ≤ y) (k : y ≤ 2) : (y-2)^2 ≤ (x-2)^2 := by
  have t := Int.mul_nonneg (a := y-x) (b := 4-x-y) (by omega) (by omega)
  grind
