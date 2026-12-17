import Lean

theorem result (a b u v : Int) (h : u<v) (k : a*v+b≤a*u+b) : a≤0 := by
  apply Classical.byContradiction
  intro hn
  have t := Int.mul_pos (a := a) (b := v-u) (by omega) (by omega)
  grind
