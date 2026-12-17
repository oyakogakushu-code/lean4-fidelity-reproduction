import Lean

def space : List (Nat × Nat) := [(0,1), (0,2), (0,3), (1,0), (1,2), (1,3), (2,0), (2,1), (2,3), (3,0), (3,1), (3,2)]
theorem result : (space.filter (fun p => decide (p.1 < p.2))).length = 6 ∧
  (space.filter (fun p => p.1 == 0 && p.2 % 2 == 0)).length = 1 := by decide
