import Lean

def outcomes : List (Nat × Nat) :=
  [(0, 0), (0, 1), (0, 2), (0, 3),
   (1, 0), (1, 1), (1, 2), (1, 3),
   (2, 0), (2, 1), (2, 2), (2, 3),
   (3, 0), (3, 1), (3, 2), (3, 3)]

def sumThree (p : Nat × Nat) : Bool := p.1 + p.2 == 3
def orderedThree (p : Nat × Nat) : Bool := sumThree p && decide (p.1 ≤ p.2)

theorem p06 : (outcomes.filter orderedThree).length ≠ (outcomes.filter sumThree).length := by
  decide
