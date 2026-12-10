import Mathlib

/-- One infinite family meets both lower bounds from Question 6.1(5). -/
def wishpool_target_prop : Prop :=
  ∃ (k : ℕ) (r : ℝ), 0 < k ∧ 0 < r ∧ r < 1 ∧
    ∃ (G : ℕ → Type) (groups : ∀ n, Group (G n)),
      (∀ m n : ℕ, m ≠ n →
        letI := groups m
        letI := groups n
        ¬ Nonempty (G m ≃* G n)) ∧
      ∀ n : ℕ,
        letI := groups n
        Finite (G n) ∧
        ¬ Group.IsSolvable (G n) ∧
        (∃ N : Subgroup (G n), IsLeast {H : Subgroup (G n) | H.Normal ∧ H ≠ ⊥} N) ∧
        r ≤ (Nat.card {g : G n // orderOf g ∣ k} : ℝ) / Nat.card (G n) ∧
        r ≤ (Nat.card {g : G n // orderOf g = k} : ℝ) / Nat.card (G n)
