import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Prod

/-- The four sets of shaded cells in the order of Conjecture 1. -/
def Class69InvolutionTarget.R : Fin 4 → Finset (ℕ × ℕ) := fun a =>
  match a.1 with
  | 0 => {(1, 2), (1, 1), (2, 1), (0, 0)}
  | 1 => {(2, 2), (0, 1), (1, 1), (1, 0)}
  | 2 => {(0, 2), (1, 1), (2, 1), (1, 0)}
  | _ => {(1, 2), (0, 1), (1, 1), (2, 0)}

/-- Cell coordinates count selected positions to the left and selected values below. -/
def Class69InvolutionTarget.box {n : ℕ} (σ : Equiv.Perm (Fin n))
    (i j r : Fin n) : ℕ × ℕ :=
  ((if i < r then 1 else 0) + (if j < r then 1 else 0),
    (if σ i < σ r then 1 else 0) + (if σ j < σ r then 1 else 0))

/-- An occurrence is an increasing pair with no other point in a shaded cell. -/
def Class69InvolutionTarget.IsOccurrence {n : ℕ} (R : Finset (ℕ × ℕ))
    (σ : Equiv.Perm (Fin n)) (i j : Fin n) : Prop :=
  i < j ∧ σ i < σ j ∧ ∀ r, r ≠ i → r ≠ j → Class69InvolutionTarget.box σ i j r ∉ R

/-- Count the pairs that are occurrences. -/
def Class69InvolutionTarget.occ {n : ℕ} (R : Finset (ℕ × ℕ))
    (σ : Equiv.Perm (Fin n)) : ℕ := by
  letI : DecidablePred (fun p : Fin n × Fin n =>
      Class69InvolutionTarget.IsOccurrence R σ p.1 p.2) := fun p => by
    unfold Class69InvolutionTarget.IsOccurrence
    infer_instance
  exact (((Finset.univ : Finset (Fin n)) ×ˢ (Finset.univ : Finset (Fin n))).filter
    fun p : Fin n × Fin n => Class69InvolutionTarget.IsOccurrence R σ p.1 p.2).card

/-- Conjecture 1 of arXiv:2606.14367v1, equidistribution on involutions. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, ∀ a b : Fin 4,
    ((Finset.univ : Finset (Equiv.Perm (Fin n))).filter
      fun σ => σ * σ = 1 ∧ Class69InvolutionTarget.occ (Class69InvolutionTarget.R a) σ = k).card =
    ((Finset.univ : Finset (Equiv.Perm (Fin n))).filter
      fun σ => σ * σ = 1 ∧ Class69InvolutionTarget.occ (Class69InvolutionTarget.R b) σ = k).card
