import Lean

theorem result (a b u v : Int) : (a*(u+v)+b)+(a*0+b)=(a*u+b)+(a*v+b) := by grind
