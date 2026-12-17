import Lean

theorem result (a b k : Int) : (a*(k+1)+b)-(a*k+b)=a ∧ (a*(k-1)+b)-(a*k+b)= -a := by grind
