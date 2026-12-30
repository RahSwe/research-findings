import Weyl
set_option maxRecDepth 4096
set_option maxHeartbeats 1500000
-- SPDX-License-Identifier: Apache-2.0
-- Richard Sahlberg, 2026. See Weyl.lean for upstream attribution.
namespace OMA.USp
open Matrix MvPolynomial MeasureTheory OMA.S_oeis_a138540

noncomputable def coefP : ℕ → MvPolynomial (Fin 3) ℚ
  | 0 => 1
  | 1 => -X 0
  | 2 => X 1
  | 3 => -X 2
  | 4 => X 1
  | 5 => -X 0
  | _ => 1

lemma coeffMiddle (A : M6) (hA : A ∈ symplecticGroup (Fin 3) ℂ) :
    A.charpoly.coeff 3 = -av A 2 := by
  have E := CH_trace hA 3
  simp only [trace_inv_pow_mul_pow hA, Finset.sum_range_succ, Finset.sum_range_zero, zero_add] at E
  norm_num at E
  have c0 : A.charpoly.coeff 0 = 1 := by rw [coeff_palin hA 0 (by norm_num), Nat.sub_zero, coeff6]
  have c1 : A.charpoly.coeff 1 = -trace A := by rw [coeff_palin hA 1 (by norm_num), show 6 - 1 = 5 by rfl, coeff5]
  rw [c0,c1,coeff2_eq A hA,coeff4,coeff5,coeff6,q_zero] at E
  simp [av,ap,pv,map_smul,Rat.smul_def,q,pow_succ] at E ⊢
  linear_combination E / 6

lemma coefficientP (A : M6) (hA : A ∈ symplecticGroup (Fin 3) ℂ) (k : ℕ) (hk : k ≤ 6) :
    aeval (av A) (coefP k) = A.charpoly.coeff k := by
  have c0 : A.charpoly.coeff 0 = 1 := by rw [coeff_palin hA 0 (by norm_num), Nat.sub_zero, coeff6]
  have c1 : A.charpoly.coeff 1 = -trace A := by rw [coeff_palin hA 1 (by norm_num), show 6 - 1 = 5 by rfl, coeff5]
  have c4 : A.charpoly.coeff 4 = av A 1 := by
    simpa using (coeff_palin hA 2 (by norm_num)).symm.trans (coeff2_eq A hA)
  interval_cases k <;> simp [coefP,c0,c1,coeff2_eq A hA,coeffMiddle A hA,c4,coeff5,coeff6,av_zero]

def gap (m k : ℕ) := Int.natAbs ((k : ℤ) - (m : ℤ))

/-- Power trace expressed in the three elementary coefficients via
    the reciprocal characteristic polynomial. -/
noncomputable def powerP : ℕ → MvPolynomial (Fin 3) ℚ
  | 0 => 6
  | 1 => X 0
  | 2 => X 0 ^ 2 - 2 * X 1
  | 3 => X 0 ^ 3 - 3 * X 0 * X 1 + 3 * X 2
  | n+4 => -(∑ k ∈ Finset.range 6, coefP (k+1) *
      powerP (min (gap (n+4) (k+1)) (n+3)))
termination_by n => n
decreasing_by omega

theorem power_eval (A : M6) (hA : A ∈ symplecticGroup (Fin 3) ℂ) (m : ℕ) :
    aeval (av A) (powerP m) = q A m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    match m with
    | 0 => simp [powerP,q_zero]
    | 1 => simp [powerP,q,av_zero]
    | 2 => simp [powerP,av,ap,pv,map_smul,Rat.smul_def,q,pow_succ]
    | 3 => simp [powerP,av,ap,pv,map_smul,Rat.smul_def,q,pow_succ]; ring
    | n+4 =>
      have E := CH_trace hA (n+4)
      rw [Finset.sum_range_succ'] at E
      have c0 : A.charpoly.coeff 0 = 1 := by rw [coeff_palin hA 0 (by norm_num), Nat.sub_zero, coeff6]
      simp only [trace_inv_pow_mul_pow hA,c0,one_mul,Nat.cast_zero,zero_sub,Int.natAbs_neg,
        Int.natAbs_natCast] at E
      rw [powerP,map_neg,map_sum]
      apply neg_eq_iff_eq_neg.mpr
      refine Eq.trans ?_ (eq_neg_of_add_eq_zero_left E)
      refine Finset.sum_congr rfl fun k hk => ?_
      have hk' := Finset.mem_range.mp hk
      have le : gap (n+4) (k+1) ≤ n+3 := by unfold gap; omega
      rw [map_mul, coefficientP A hA _ (by omega), min_eq_left le, ih _ (by omega)]
      rfl

noncomputable def mixedP (ns : List ℕ) := (ns.map powerP).prod

theorem mixedHaar [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
    [μ.IsHaarMeasure] [IsProbabilityMeasure μ] (ns : List ℕ) :
    ∫ A : USp6, (ns.map (fun k => trace (mat A ^ k))).prod ∂μ = (Jf (mixedP ns) : ℂ) := by
  rw [← I_eq_J μ, Ig]
  apply integral_congr_ae
  filter_upwards with A
  unfold mixedP
  induction ns with
  | nil => simp
  | cons k ks ih => simp only [List.map_cons,List.prod_cons,map_mul,power_eval _ (mat_symp A),ih]

#print axioms mixedHaar
end OMA.USp
