import Lean

def D (A B C : Int × Int) : Int :=
  (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1)

def shear (P : Int × Int) : Int × Int := (P.1 + 3 * P.2 - 2, P.2 + 5)

theorem g01 (A B C : Int × Int) : D (shear A) (shear B) (shear C) = D A B C := by
  simp only [D, shear]
  grind
