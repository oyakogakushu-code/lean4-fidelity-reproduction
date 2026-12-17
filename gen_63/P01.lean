import Lean

def outcomes : List (Nat × Nat) :=
  [(0, 1), (0, 2), (0, 3),
   (1, 0), (1, 2), (1, 3),
   (2, 0), (2, 1), (2, 3),
   (3, 0), (3, 1), (3, 2)]

def smaller (p : Nat × Nat) : Bool := decide (p.1 < p.2)
def zeroEven (p : Nat × Nat) : Bool := p.1 == 0 && p.2 % 2 == 0

theorem p01 : outcomes.length = 12 ∧ outcomes.Nodup ∧
    (outcomes.filter smaller).length = 6 ∧ (outcomes.filter zeroEven).length = 1 := by
  decide
