import Lean

theorem f06 : ¬ (∀ a b : Int, a > 0 → ∀ z : Int, ∃ x : Int, a * x + b = z) := by
  intro h
  obtain ⟨x, hx⟩ := h 2 0 (by decide) 1
  omega
