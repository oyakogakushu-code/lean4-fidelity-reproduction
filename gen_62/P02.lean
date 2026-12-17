import Lean

def space : List (Nat × Nat) := [(1,1), (1,2), (1,3), (1,4), (1,5), (2,1), (2,2), (2,3), (2,4), (2,5), (3,1), (3,2), (3,3), (3,4), (3,5)]
theorem result : (space.filter (fun p => decide (p.1+p.2=3 ∧ p.1>p.2))).length=1 ∧
  (space.filter (fun p => p.1+p.2 == 5)).length=3 := by decide
