import Mathlib

open PowerSeries

private def hardinA233123Earlier {n : ℕ} (a : Fin n → Fin 2 → Fin 6)
    (i : Fin n) (j : Fin 2) (d : Fin 6) : Prop :=
  ∃ (r : Fin n) (k : Fin 2), (r < i ∨ r = i ∧ k < j) ∧ a r k = d

/-- The flags indicate whether 1 and 2 have already occurred before this array. -/
private def hardinA233123Normal {n : ℕ} (seen : Bool × Bool)
    (a : Fin n → Fin 2 → Fin 6) : Prop :=
  ∀ i j, ((a i j = 2 ∨ a i j = 3 ∨ a i j = 4) →
        seen.1 = true ∨ hardinA233123Earlier a i j 1) ∧
    (a i j = 3 → seen.2 = true ∨ hardinA233123Earlier a i j 2)

private def hardinA233123Bond (x y : Fin 6) : Prop :=
  x ≠ y ∧ x.val + y.val ≠ 5

private def hardinA233123Legal {n : ℕ} (a : Fin n × Fin 2 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ a (i, 0) = 0) ∧
    (∀ i : Fin n, hardinA233123Bond (a (i, 0)) (a (i, 1))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n) (j : Fin 2),
      hardinA233123Bond (a (i, j)) (a (⟨i.val + 1, h⟩, j))) ∧
    hardinA233123Normal (false, false) (fun i j => a (i, j))

/-- The count is zero at height zero because a top left cell is required. -/
noncomputable def hardinA233123Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun a : Fin n × Fin 2 → Fin 6 => hardinA233123Legal a)).card

/-- Barker's conjecture with the two invertible factors multiplied through. -/
def wishpool_target_prop : Prop :=
  (1 - 4 * X) * (1 - 12 * X) *
      (PowerSeries.mk fun n => (hardinA233123Count n : ℤ)) =
    X * (1 - 8 * X)
