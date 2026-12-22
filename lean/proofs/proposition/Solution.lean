import Target
import ChowlaOpus.Main

open scoped BigOperators

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  unfold wishpool_target_prop
  rintro ⟨c, hc, hbound⟩
  obtain ⟨A, hsize, hcounterexample⟩ := ChowlaOpus.main_theorem c hc 1
  let toNat : ℕ+ ↪ ℕ := ⟨PNat.val, PNat.coe_injective⟩
  let B : Finset ℕ := A.map toNat
  have hcard : B.card = A.card := Finset.card_map toNat
  have hnonempty : B.Nonempty := by
    apply Finset.card_pos.mp
    rw [hcard]
    exact Nat.lt_of_lt_of_le Nat.zero_lt_one hsize
  have hzero : 0 ∉ B := by
    intro h
    obtain ⟨n, _, hn⟩ := Finset.mem_map.mp (show 0 ∈ A.map toNat from h)
    change (n : ℕ) = 0 at hn
    exact (PNat.ne_zero n) hn
  obtain ⟨θ, hθ⟩ := hbound B hnonempty hzero
  rw [hcard] at hθ
  have hsum : ChowlaOpus.cosineSum A (θ / (2 * Real.pi)) =
      ∑ n ∈ B, Real.cos ((n : ℝ) * θ) := by
    simp only [ChowlaOpus.cosineSum, B, Finset.sum_map]
    refine Finset.sum_congr rfl fun n _ => ?_
    change Real.cos (2 * Real.pi * ((n : ℕ) : ℝ) * (θ / (2 * Real.pi))) =
      Real.cos (((n : ℕ) : ℝ) * θ)
    congr 1
    field_simp [Real.pi_ne_zero] <;> ring
  have hlower := hcounterexample (θ / (2 * Real.pi))
  rw [hsum] at hlower
  exact lt_asymm hθ hlower
