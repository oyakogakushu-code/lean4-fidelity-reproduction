import Lean

theorem a05 : ¬ (∀ x y : Int, x^2 = y^2 → y ≥ 0 → x = y) := by
  intro h
  exact (by decide : (-1 : Int) ≠ 1) (h (-1) 1 (by decide) (by decide))
