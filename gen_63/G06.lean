import Lean

def D (A B C : Int × Int) : Int :=
  (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

theorem g06 : ¬ (∀ A B C : Int × Int, D A B C = D B A C) := by
  intro h
  exact (by decide : D (0, 0) (1, 0) (0, 1) ≠ D (1, 0) (0, 0) (0, 1))
    (h (0, 0) (1, 0) (0, 1))
