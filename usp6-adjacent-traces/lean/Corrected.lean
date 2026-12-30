import Weyl
-- SPDX-License-Identifier: Apache-2.0
-- Richard Sahlberg, 2026. Generalizes the sixth-moment argument by wE7
-- in Left to Solve PR 255661. See NOTICE and Weyl.lean for attribution.
namespace OMA.USp
open Matrix MvPolynomial MeasureTheory OMA.S_oeis_a138540

/-- Independently computed from walks of length 0 through 35 in the rank-three chamber. -/
def corrected : List ℕ := [1,0,1,0,3,0,15,0,104,0,909,0,9449,0,112398,0,1489410,0,
  21562086,0,336086022,0,5577242292,0,97671172836,0,1792348213025,0,
  34268124834495,0,679376016769260,0,13911118850603610,0,293220749128031010,0]

set_option maxHeartbeats 6000000 in
theorem checkTable : ∀ n < 36, E1Z n = 6 * (corrected.getD n 0 : ℤ) := by
  decide +kernel

theorem tracePolynomial (n : ℕ) (hn : n < 36) :
    Jf (X 0 ^ n) = (corrected.getD n 0 : ℚ) := by
  rw [Jf, map_pow, aeval_X]
  have e : Ax 0 = e1x := rfl
  rw [e, Lam_D2_e1]
  have h : (E1Z n : ℚ) = 6 * (corrected.getD n 0 : ℚ) := by
    rw [checkTable n hn]
    push_cast <;> rfl
  rw [E1Z] at h
  push_cast at h
  apply (div_eq_iff (by norm_num : (6:ℚ) ≠ 0)).2
  rw [mul_comm, ← h]
  refine Finset.sum_congr rfl fun m hm => Finset.sum_congr rfl fun k hk => ?_
  have hm' : m ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
  have hk' : k ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [chooseF_eq hm', chooseF_eq hk', phiQ_eq _ _ _ (by omega) (by omega) (by omega)]
  push_cast
  ring

variable [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
  [μ.IsHaarMeasure] [IsProbabilityMeasure μ]

theorem correctedMoments (n : ℕ) (hn : n < 36) :
    ∫ A, (mat A).trace ^ n ∂μ = (corrected.getD n 0 : ℂ) := by
  have e : ∀ A : USp6, (mat A).trace ^ n = aeval (av (mat A)) (X 0 ^ n : MvPolynomial (Fin 3) ℚ) := by
    intro A; rw [map_pow, aeval_X, av_zero]
  simp_rw [e]
  have H := I_eq_J μ (X 0 ^ n : MvPolynomial (Fin 3) ℚ)
  rw [Ig] at H
  rw [H, tracePolynomial n hn]
  norm_num

theorem sixth_ne_fourteen : (∫ A, (mat A).trace ^ 6 ∂μ) ≠ 14 := by
  rw [correctedMoments μ 6 (by decide)]
  norm_num [corrected]
#print axioms correctedMoments
#print axioms sixth_ne_fourteen
end OMA.USp

namespace OMA.USp
open Matrix MeasureTheory OMA.S_oeis_a138540

/-- The catalogue's quantifier shape, with corrected data extended through degree 35. -/
theorem correctedTarget :
    ∀ [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
      [μ.IsHaarMeasure] [IsProbabilityMeasure μ], ∀ n : Fin corrected.length,
        ∫ A : USp6, ((A.1.1 : Matrix (Fin 3 ⊕ Fin 3) (Fin 3 ⊕ Fin 3) ℂ).trace) ^ (n : ℕ) ∂μ
          = (corrected.get n : ℂ) := by
  intro m b μ h p n
  have hn : n.val < 36 := n.isLt
  have e : corrected.getD n.val 0 = corrected.get n := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem n.isLt]
    rfl
  exact (correctedMoments μ n.val hn).trans (congrArg (fun x : ℕ => (x : ℂ)) e)

/-- Nonvacuous counterexample, independently of any unproved challenge declaration. -/
theorem counterexample :
    ∃ (_ : MeasurableSpace USp6) (_ : BorelSpace USp6) (μ : Measure USp6),
      μ.IsHaarMeasure ∧ IsProbabilityMeasure μ ∧ (∫ A, (mat A).trace ^ 6 ∂μ) ≠ 14 := by
  obtain ⟨m,b,μ,h,p⟩ := exists_haar_prob
  exact ⟨m,b,μ,h,p,@sixth_ne_fourteen m b μ h p⟩
#print axioms correctedTarget
#print axioms counterexample
end OMA.USp
