import Lean

theorem result : ¬ (∀ a b u v : Int, a*u+b=u → a*v+b=v → a=1 ∧ b=0) := by
  intro h
  have t := (h 0 0 0 0 (by decide) (by decide)).1
  omega
