-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.WreathProducts.McCullochLee

theorem wishpool_solution : wishpool_target_prop := by
  classical
  obtain ⟨k, r, _, hk, _, hrPos, hrLtOne, _, _, hNoniso, hFamily⟩ :=
    D5.S3.FiniteGroups.WreathProducts.McCullochLee.question_6_1_5
  let Wreath (n : ℕ) := alternatingGroup (Fin 5) ≀ᵣ Multiplicative (Fin n → ZMod 2)
  have hrPosReal : 0 < (r : ℝ) := by exact_mod_cast hrPos
  have hrLtOneReal : (r : ℝ) < 1 := by exact_mod_cast hrLtOne
  unfold wishpool_target_prop
  refine ⟨k, (r : ℝ), hk, hrPosReal, hrLtOneReal,
    (fun n => Wreath (n + 4)), (fun _ => inferInstance), ?_, ?_⟩
  · intro m n hmn
    exact hNoniso (m := m + 4) (n := n + 4) (by omega)
  · intro n
    obtain ⟨hFinite, hNonsolvable, hMonolith, _, hDivides, hExact⟩ :=
      hFamily (n + 4) (by omega)
    letI : Finite (Wreath (n + 4)) := hFinite
    refine ⟨hFinite, hNonsolvable, ⟨_, hMonolith⟩, ?_, ?_⟩
    · have hDividingCard :
          Nat.card {g : Wreath (n + 4) // orderOf g ∣ k} = Nat.card (Wreath (n + 4)) :=
        Nat.card_congr
          { toFun := Subtype.val
            invFun := fun g => ⟨g, hDivides g⟩
            left_inv := fun g => Subtype.ext rfl
            right_inv := fun _ => rfl }
      have hCardPos : 0 < (Nat.card (Wreath (n + 4)) : ℝ) := by
        exact_mod_cast (Nat.card_pos (α := Wreath (n + 4)))
      change (r : ℝ) ≤
        (Nat.card {g : Wreath (n + 4) // orderOf g ∣ k} : ℝ) / Nat.card (Wreath (n + 4))
      rw [hDividingCard, div_self (ne_of_gt hCardPos)]
      exact hrLtOneReal.le
    · change (r : ℝ) ≤
        (Nat.card {g : Wreath (n + 4) // orderOf g = k} : ℝ) / Nat.card (Wreath (n + 4))
      have hExactReal :
          (r : ℝ) <
            (((Nat.card {g : Wreath (n + 4) // orderOf g = k} : ℚ) /
                (Nat.card (Wreath (n + 4)) : ℚ)) : ℝ) :=
        Rat.cast_lt.2 hExact
      simpa only [Rat.cast_div, Rat.cast_natCast] using hExactReal.le
