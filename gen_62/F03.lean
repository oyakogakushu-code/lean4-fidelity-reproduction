import Lean

theorem result (a b p q : Int) : a*(p+2)+b=q+2*a ↔ a*p+b=q := by grind
