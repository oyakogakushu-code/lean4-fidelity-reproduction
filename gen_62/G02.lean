import Lean

def distSq (p q : Int × Int) := (p.1-q.1)^2+(p.2-q.2)^2
def rot (p : Int × Int) : Int × Int := (-p.2,p.1)
theorem result (p q : Int × Int) : distSq (rot p) (rot q) = distSq p q := by
  simp only [distSq,rot]
  grind
