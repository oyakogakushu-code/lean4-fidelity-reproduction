import Lean

def space : List (Nat × Nat) := [(0,0), (0,1), (0,2), (0,3), (1,0), (1,1), (1,2), (1,3), (2,0), (2,1), (2,2), (2,3), (3,0), (3,1), (3,2), (3,3)]
theorem result : (space.filter (fun p => decide (p.1+p.2=3 ∧ p.1≤p.2))).length ≠
  (space.filter (fun p => p.1+p.2 == 3)).length := by decide
