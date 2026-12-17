import Lean

def D (A B C : Int × Int) : Int :=
  (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

def scaleMove (P : Int × Int) : Int × Int := (2 * P.1 + 1, -3 * P.2 + 4)

theorem g04 (A B C : Int × Int) :
    D (scaleMove A) (scaleMove B) (scaleMove C) = -6 * D A B C := by
  simp only [D, scaleMove]
  grind
