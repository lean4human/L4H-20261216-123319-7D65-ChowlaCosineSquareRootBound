/-
SPDX-License-Identifier: Apache-2.0
Source: shengtongz/chowla-cosine-counterexample, 23b05e1a1668ee82b595de99a9e870db95adb927.
Palomar credits Shengtong Zhang. See the accompanying LICENSE.
Modified for the Lean4Human helper module format.
-/
import ChowlaOpus.Parts.Fejer
import ChowlaOpus.Parts.Bump
import ChowlaOpus.Parts.J0
import ChowlaOpus.Parts.Mellin
import ChowlaOpus.Parts.Annulus
import ChowlaOpus.Parts.Coeff
import ChowlaOpus.Parts.W
import ChowlaOpus.Parts.Q
import ChowlaOpus.Parts.Var
import ChowlaOpus.Parts.AsmA
import ChowlaOpus.Parts.Saw
import ChowlaOpus.Parts.Aux3
import ChowlaOpus.Parts.Poisson
import ChowlaOpus.Parts.Gauss
import ChowlaOpus.Parts.KChar
import ChowlaOpus.Parts.Phase
import ChowlaOpus.Parts.CRT
import ChowlaOpus.Parts.W9
import ChowlaOpus.Parts.W10
import ChowlaOpus.Parts.AsmB
import ChowlaOpus.Parts.Partial
import ChowlaOpus.Parts.Spencer
import ChowlaOpus.Parts.Mesh
import ChowlaOpus.Parts.Rounding
import ChowlaOpus.Parts.MainOf

/-!
# Theorem 1: a counterexample to Chowla's cosine conjecture
-/

namespace ChowlaOpus

theorem lemma3_final : Lemma3Statement :=
  lemma3Statement_holds bumpStatement_holds
    (coeffStatement_holds annulusStatement_holds)
    (coeffMassStatement_holds annulusStatement_holds)
    (wboundStatement_holds annulusStatement_holds fejerStatement_holds)
    (qposStatement_holds j0Statement_holds besselPlaneStatement_holds multStatement_holds
      (mellinStatement_holds j0Statement_holds besselPlaneStatement_holds)
      annulusStatement_holds fejerStatement_holds)
    (varStatement_holds annulusStatement_holds fejerStatement_holds
      (wrepStatement_holds annulusStatement_holds fejerStatement_holds)
      (wboundStatement_holds annulusStatement_holds fejerStatement_holds))

theorem profile_final : ProfileStatement :=
  profileStatement_holds lemma3_final sawStatement_holds fejerStatement_holds
    fourierDecayStatement_holds

theorem weights_final : WeightsStatement :=
  weightsStatement_holds profile_final crtStatement_holds
    (phaseStatement_holds kernelCharStatement_holds) rowSumStatement_holds multStatement_holds
    (w9Statement_holds rowSumStatement_holds poissonStatement_holds
      plainPoissonStatement_holds multStatement_holds)
    (w10Statement_holds rowSumStatement_holds poissonStatement_holds
      fourierDecayStatement_holds)

theorem rounding_final : RoundingStatement :=
  roundingStatement_holds (spencerStatement_holds partialColoringStatement_holds)
    meshStatement_holds

/-- **Theorem 1.** For every `ε > 0` there are arbitrarily large finite sets `A` of positive
integers with `f_A(t) > -ε √|A|` for every real `t`. -/
theorem main_theorem (ε : ℝ) (hε : 0 < ε) (N : ℕ) :
    ∃ A : Finset ℕ+, N ≤ A.card ∧ ∀ t : ℝ, -ε * Real.sqrt (A.card : ℝ) < cosineSum A t :=
  cosine_counterexample_of weights_final rounding_final ε hε N

end ChowlaOpus
