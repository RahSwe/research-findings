import HaarWalk
import Quadratic
/- SPDX-License-Identifier: Apache-2.0
RahSwe. The optimal mean squared error for Haar USp(6). -/
namespace OMA.USp.Rows
open MeasureTheory Matrix OMA.S_oeis_a138540 Recovery Filter Topology
noncomputable section
set_option maxHeartbeats 2500000
def tr (n : ℕ) (A : USp6) : ℝ := (trace (mat A ^ n)).re

lemma realTrace (n : ℕ) (A : USp6) : (tr n A : ℂ) = trace (mat A ^ n) := by
  have e := trace_inv_pow (mat_symp A) n
  rw [inv_eq_star_of_unitary (mat_unitary A),← star_pow] at e
  change trace ((mat A ^ n)ᴴ) = _ at e
  rw [trace_conjTranspose] at e
  have h := congrArg Complex.im e
  simp at h
  apply Complex.ext
  · simp [tr]
  · simp; linarith

@[fun_prop] lemma trCont (n : ℕ) : Continuous (tr n) :=
  Complex.continuous_re.comp (continuous_mat.pow n).matrix_trace

def residual (n i : ℕ) (A : USp6) := tr (n+i) A * tr (n+i+1) A - tr 1 A
lemma residualCont (n i : ℕ) : Continuous (residual n i) :=
  ((trCont _).mul (trCont _)).sub (trCont _)

variable [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
    [μ.IsHaarMeasure] [IsProbabilityMeasure μ]

lemma moment (ns : List ℕ) :
    (∫ A, (ns.map (fun k => tr k A)).prod ∂μ) = (M (ns.map Nat.cast) : ℝ) := by
  apply Complex.ofReal_injective
  rw [← integral_complex_ofReal,Complex.ofReal_intCast,← haarWalk μ ns]
  apply integral_congr_ae
  filter_upwards with A
  induction ns with
  | nil => simp
  | cons k ks ih => simp only [List.map_cons,List.prod_cons,Complex.ofReal_mul,realTrace,ih]

lemma haarCov (n : ℕ) (hn : 9 ≤ n) (i k : ℕ) (hik : i ≤ k) :
    (∫ A, residual n i A * residual n k A ∂μ) =
      (Stable.kernel ((k:ℤ)-i) : ℝ) := by
  have a := moment μ [n+i,n+i+1,n+k,n+k+1]
  have b := moment μ [n+i,n+i+1,1]
  have c := moment μ [n+k,n+k+1,1]
  have d := moment μ [1,1]
  simp only [List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,
    Nat.cast_add,Nat.cast_one] at a b c d
  rw [← Stable.allLags ((n:ℤ)+i) _ (by omega) (by omega)]
  unfold Stable.covariance
  rw [show (n:ℤ)+i+1+(k-i)=n+k+1 by omega, show (n:ℤ)+i+(k-i)=n+k by omega]
  push_cast
  rw [← a,← b,← c,← d]
  have ig (f : USp6 → ℝ) (hf : Continuous f) : Integrable f μ :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [← integral_sub,← integral_sub,← integral_add]
  · apply integral_congr_ae
    filter_upwards with A
    unfold residual
    ring
  all_goals apply ig; fun_prop

def mse (n N : ℕ) (w : ℕ → ℝ) : ℝ :=
  ∫ A, ((∑ i ∈ Finset.range N, w i * (tr (n+i) A * tr (n+i+1) A)) - tr 1 A)^2 ∂μ

theorem haarRisk (n : ℕ) (hn : 9 ≤ n) (N : ℕ) (w : ℕ → ℝ) (hw : admissible N w) :
    mse μ n N w = risk w N := by
  have unit := hw.2
  rw [sumRange] at unit
  have e (A : USp6) : accum (residual n) w N A =
      (∑ i ∈ Finset.range N, w i * (tr (n+i) A * tr (n+i+1) A)) - tr 1 A := by
    simp only [accum,residual,mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul,unit,one_mul]
  unfold mse
  simp_rw [← e]
  rw [expandRisk μ _ (residualCont n) (haarCov μ n hn)]
  simp only [risk,trim w N hw.1]

/-- Exact finite sandwich from the paper. All indices start at zero. -/
theorem finiteHaar (n N : ℕ) (hn : 9 ≤ n) (hN : 5 ≤ N) :
    840 / (((N:ℝ)+5)^3 - (N+5)) ≤ best (mse μ n) N ∧
    best (mse μ n) N ≤ mse μ n N (taper N) ∧
    mse μ n N (taper N) ≤ 840 / (N:ℝ)^3 := by
  let A := {y | ∃ w, admissible N w ∧ y = mse μ n N w}
  have hp : (0:ℝ) < N := by exact_mod_cast (show 0<N by omega)
  have d : 0 < ((N:ℝ)+5)^3 - (N+5) := by
    nlinarith [pow_pos hp 3,sq_nonneg (N:ℝ)]
  have low : 840 / (((N:ℝ)+5)^3 - (N+5)) ∈ lowerBounds A := by
    rintro _ ⟨w,hw,rfl⟩
    rw [haarRisk μ n hn N w hw,div_le_iff₀ d,mul_comm]
    have a := sharpLower w N hw.1 hw.2
    push_cast at a
    exact a
  obtain ⟨ha,hb⟩ := upperReal N hN
  have ht : mse μ n N (taper N) ∈ A := ⟨_,ha,rfl⟩
  refine ⟨le_csInf ⟨_,ht⟩ low,csInf_le ⟨_,low⟩ ht,?_⟩
  rw [haarRisk μ n hn N _ ha,le_div_iff₀ (pow_pos hp 3),mul_comm]
  exact hb

theorem optimalHaar (n : ℕ) (hn : 9 ≤ n) :
    Tendsto (fun N : ℕ => (N:ℝ)^3 * best (mse μ n) N) atTop (𝓝 840) ∧
    Tendsto (fun N : ℕ => (N:ℝ)^3 * mse μ n N (taper N)) atTop (𝓝 840) :=
  recoveryLimit _ (haarRisk μ n hn)

#print axioms haarRisk
#print axioms finiteHaar
#print axioms optimalHaar
end
end OMA.USp.Rows
