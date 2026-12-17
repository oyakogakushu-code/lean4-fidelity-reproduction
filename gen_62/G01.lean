import Lean

def D (a b c : Int × Int) : Int :=
  (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)
def T (p : Int × Int) : Int × Int := (p.1+3*p.2-2,p.2+5)
theorem result (a b c : Int × Int) : D (T a) (T b) (T c) = D a b c := by
  simp only [D,T]
  grind
