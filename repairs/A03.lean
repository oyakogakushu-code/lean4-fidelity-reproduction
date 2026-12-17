import Lean

theorem result (x : Int) : 4 ≤ (x+1)^2 ↔ x ≤ -3 ∨ x ≥ 1 := by
  constructor
  · intro h
    by_cases a : x ≤ -3
    · exact Or.inl a
    · right
      apply Classical.byContradiction
      intro b
      have : x = -2 ∨ x = -1 ∨ x = 0 := by omega
      grind
  · intro h
    cases h with
    | inl h =>
      have t := Int.mul_nonneg (a := -3-x) (b := 1-x) (by omega) (by omega)
      grind
    | inr h =>
      have t := Int.mul_nonneg (a := x+3) (b := x-1) (by omega) (by omega)
      grind
