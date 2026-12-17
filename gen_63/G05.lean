import Lean

theorem g05 : ¬ (∀ x y : Int, x^2 + y^2 = 25 → x ≥ 0 → y ≥ 0 → x = 3 ∧ y = 4) := by
  intro h
  exact (by decide : (4 : Int) ≠ 3) (h 4 3 (by decide) (by decide) (by decide)).1
