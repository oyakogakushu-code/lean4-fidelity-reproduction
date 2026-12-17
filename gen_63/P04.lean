import Lean

def outcomes : List (Nat × Nat) :=
  [(0, 0), (0, 1), (0, 2), (0, 3), (0, 4),
   (1, 0), (1, 1), (1, 2), (1, 3), (1, 4),
   (2, 0), (2, 1), (2, 2), (2, 3), (2, 4),
   (3, 0), (3, 1), (3, 2), (3, 3), (3, 4),
   (4, 0), (4, 1), (4, 2), (4, 3), (4, 4)]

def divThree (p : Nat × Nat) : Bool := (p.1 + p.2) % 3 == 0
def equalCards (p : Nat × Nat) : Bool := p.1 == p.2

theorem p04 : (outcomes.filter divThree).length = 8 ∧
    ((outcomes.filter divThree).filter equalCards).length = 2 := by decide
