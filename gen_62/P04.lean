import Lean

def space : List (Nat × Nat) := [(0,0), (0,1), (0,2), (0,3), (0,4), (1,0), (1,1), (1,2), (1,3), (1,4), (2,0), (2,1), (2,2), (2,3), (2,4), (3,0), (3,1), (3,2), (3,3), (3,4), (4,0), (4,1), (4,2), (4,3), (4,4)]
def div3 (p : Nat × Nat) := (p.1+p.2)%3 == 0
theorem result : (space.filter div3).length = 8 ∧
  (space.filter (fun p => div3 p && p.1 == p.2)).length = 2 := by decide
