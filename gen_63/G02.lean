import Lean

def distSq (P Q : Int × Int) : Int := (P.1 - Q.1)^2 + (P.2 - Q.2)^2
def quarterTurn (P : Int × Int) : Int × Int := (-P.2, P.1)

theorem g02 (P Q : Int × Int) : distSq (quarterTurn P) (quarterTurn Q) = distSq P Q := by
  simp only [distSq, quarterTurn]
  grind
