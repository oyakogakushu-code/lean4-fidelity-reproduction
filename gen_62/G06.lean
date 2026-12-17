import Lean

def D (a b c : Int × Int) : Int :=
  (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)
theorem result : ¬ (∀ a b c : Int × Int, D a b c = D b a c) := by
  intro h
  exact (by decide : D (0,0) (1,0) (0,1) ≠ D (1,0) (0,0) (0,1)) (h _ _ _)
