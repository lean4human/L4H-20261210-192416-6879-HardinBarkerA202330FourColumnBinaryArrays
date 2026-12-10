import Mathlib

def a202330Bit (b : Bool) : ℤ := if b then 1 else 0

def a202330Horizontal (r : Fin 4 → Bool) : Prop :=
  ∀ j : Fin 2, 2 * a202330Bit (r ⟨j.val, by omega⟩) + a202330Bit (r ⟨j.val+1, by omega⟩) ≤
    2 * a202330Bit (r ⟨j.val+1, by omega⟩) + a202330Bit (r ⟨j.val+2, by omega⟩)

def a202330Valid {n : ℕ} (a : Fin (n+1) × Fin 4 → Bool) : Prop :=
  (∀ i, a202330Horizontal (fun j => a (i,j))) ∧
  ∀ i : ℕ, ∀ hi : i+2 < n+1, ∀ j : Fin 4,
    2 * a202330Bit (a (⟨i, by omega⟩,j)) + a202330Bit (a (⟨i+1, by omega⟩,j)) ≤
      2 * a202330Bit (a (⟨i+1, by omega⟩,j)) + a202330Bit (a (⟨i+2, hi⟩,j))

noncomputable def a202330Count (n : ℕ) : ℕ :=
  Nat.card {a : Fin (n+1) × Fin 4 → Bool // a202330Valid a}

noncomputable def a202330GeneratingSeries : PowerSeries ℚ :=
  PowerSeries.mk (fun n => if n = 0 then 0 else (a202330Count n : ℚ))

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → 12 * (a202330Count n : ℤ) =
    (n : ℤ)^4 + 16*(n : ℤ)^3 + 83*(n : ℤ)^2 + 176*(n : ℤ) + 156) ∧
  (let X : PowerSeries ℚ := PowerSeries.X
   a202330GeneratingSeries = X*(36-98*X+112*X^2-61*X^3+13*X^4) * ((1-X)^5)⁻¹) ∧
  (∀ n : ℕ, 6 ≤ n → (a202330Count n : ℤ) =
    5*(a202330Count (n-1) : ℤ) - 10*(a202330Count (n-2) : ℤ) + 10*(a202330Count (n-3) : ℤ) -
      5*(a202330Count (n-4) : ℤ) + (a202330Count (n-5) : ℤ))
