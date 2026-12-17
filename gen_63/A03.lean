import Lean

private theorem bound (z : Int) (h : 2 ≤ z) : 4 ≤ z * z := by
  calc
    (4 : Int) = 2 * 2 := by decide
    _ ≤ z * 2 := Int.mul_le_mul_of_nonneg_right h (by decide)
    _ ≤ z * z := Int.mul_le_mul_of_nonneg_left h (by omega)

theorem a03 (x : Int) : 4 ≤ (x + 1)^2 ↔ x ≤ -3 ∨ x ≥ 1 := by
  constructor
  · intro h
    by_cases k : x ≤ -3 ∨ x ≥ 1
    · exact k
    have casesX : x = -2 ∨ x = -1 ∨ x = 0 := by omega
    rcases casesX with rfl | rfl | rfl <;> revert h <;> decide
  · intro h
    rcases h with l | r
    · calc
        (4 : Int) ≤ (-x - 1) * (-x - 1) := bound _ (by omega)
        _ = (x + 1)^2 := by grind
    · calc
        (4 : Int) ≤ (x + 1) * (x + 1) := bound _ (by omega)
        _ = (x + 1)^2 := by grind
