import Lean

theorem f05 : ¬ (∀ a b u v : Int, a * u + b = u → a * v + b = v →
    a = 1 ∧ b = 0) := by
  intro h
  exact (by decide : (0 : Int) ≠ 1) (h 0 0 0 0 (by decide) (by decide)).1
