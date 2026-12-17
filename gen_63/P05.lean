import Lean

theorem p05 : ¬ (∀ a b : Nat, 1 ≤ a → a ≤ 6 → 1 ≤ b → b ≤ 6 →
    (a + b) % 2 = 0 → a % 2 = 0 ∧ b % 2 = 0) := by
  intro h
  have k := h 1 1 (by decide) (by decide) (by decide) (by decide) (by decide)
  omega
