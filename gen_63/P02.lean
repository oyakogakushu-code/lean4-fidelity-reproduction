import Lean

def outcomes : List (Nat × Nat) :=
  [(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
   (2, 1), (2, 2), (2, 3), (2, 4), (2, 5),
   (3, 1), (3, 2), (3, 3), (3, 4), (3, 5)]

def threeGreater (p : Nat × Nat) : Bool := decide (p.1 + p.2 = 3 ∧ p.1 > p.2)
def fiveSum (p : Nat × Nat) : Bool := p.1 + p.2 == 5

theorem p02 : (outcomes.filter threeGreater).length = 1 ∧
    (outcomes.filter fiveSum).length = 3 := by decide
