import Mathlib

open scoped BigOperators

/-- Chowla's cosine problem as recorded by Erdős, Some unsolved problems,
    Section IV, item 2, and stated by Chowla in Some Applications of a
    Method of A. Selberg, equations (1) and (14). -/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ A : Finset ℕ, A.Nonempty → 0 ∉ A →
      ∃ θ : ℝ,
        (∑ n ∈ A, Real.cos ((n : ℝ) * θ)) < -c * Real.sqrt (A.card : ℝ)
