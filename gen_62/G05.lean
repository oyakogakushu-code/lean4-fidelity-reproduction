import Lean

theorem result : ¬ (∀ x y : Int, x^2+y^2=25 → x≥0 → y≥0 → x=3 ∧ y=4) := by
  intro h
  have t := (h 0 5 (by decide) (by decide) (by decide)).1
  omega
