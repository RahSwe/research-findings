import Limit
/- SPDX-License-Identifier: Apache-2.0
RahSwe. Expand squared error one observation at a time. -/
namespace Recovery
open MeasureTheory
noncomputable section
set_option maxHeartbeats 1500000
lemma sumRange (f : ℕ → ℝ) (N : ℕ) : sum f N = ∑ i ∈ Finset.range N, f i := by
  induction N with
  | zero => simp [sum]
  | succ k ih => rw [sum,ih,Finset.sum_range_succ]

lemma oneLag (w : ℕ → ℝ) (k h : ℕ) (hh : 0 < h) :
    (∑ i ∈ Finset.range k, if (k:ℤ)-i=h then w i else 0) = shift w h k := by
  by_cases a : k < h
  · rw [shift,ite_eq_left a]
    exact Finset.sum_eq_zero fun i _ => ite_eq_right (by omega)
  · rw [shift,ite_eq_right a,Finset.sum_eq_single_of_mem (k-h) (Finset.mem_range.mpr (by omega))]
    · rw [ite_eq_left (by omega)]
    · intro i _ ne
      exact ite_eq_right (by omega)

lemma cross (w : ℕ → ℝ) (k : ℕ) :
    (∑ i ∈ Finset.range k, w i * (Stable.kernel ((k:ℤ)-i) : ℝ)) =
    -9*shift w 1 k - shift w 2 k - 2*shift w 4 k - shift w 5 k := by
  rw [← oneLag w k 1 (by decide),← oneLag w k 2 (by decide),
      ← oneLag w k 4 (by decide),← oneLag w k 5 (by decide),
      Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib,
      ← Finset.sum_sub_distrib,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have := Finset.mem_range.mp hi
  unfold Stable.kernel
  push_cast
  split_ifs <;> first | omega | ring

variable {G : Type} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
  [BorelSpace G] (μ : Measure G) [IsFiniteMeasure μ] (r : ℕ → G → ℝ)
  (hr : ∀ i, Continuous (r i))
  (hc : ∀ i k : ℕ, i ≤ k → (∫ A, r i A * r k A ∂μ) = (Stable.kernel ((k:ℤ)-i) : ℝ))

def accum (w : ℕ → ℝ) (k : ℕ) (A : G) := ∑ i ∈ Finset.range k, w i * r i A

include hr hc in
lemma expandRisk (w : ℕ → ℝ) (N : ℕ) :
    (∫ A, (accum r w N A)^2 ∂μ) =
    26*dot w (shift w 0) N - 18*dot w (shift w 1) N - 2*dot w (shift w 2) N -
    4*dot w (shift w 4) N - 2*dot w (shift w 5) N := by
  induction N with
  | zero => simp [accum,dot,sum]
  | succ k ih =>
    have ca : Continuous (accum r w k) := by
      unfold accum
      exact continuous_finsetSum _ fun i _ => continuous_const.mul (hr i)
    have a : (∫ A, accum r w k A * r k A ∂μ) =
        -9*shift w 1 k - shift w 2 k - 2*shift w 4 k - shift w 5 k := by
      rw [← cross]
      simp only [accum,Finset.sum_mul,mul_assoc]
      rw [integral_finsetSum]
      · apply Finset.sum_congr rfl
        intro i hi
        rw [integral_const_mul,hc i k (Finset.mem_range.mp hi).le]
      · intro i _
        exact (continuous_const.mul ((hr i).mul (hr k))).integrable_of_hasCompactSupport
          (HasCompactSupport.of_compactSpace _)
    have b : (∫ A, r k A * r k A ∂μ) = 26 := by simpa [Stable.kernel] using hc k k le_rfl
    have ig (f : G → ℝ) (hf : Continuous f) : Integrable f μ :=
      hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have e : (fun A => (accum r w (k+1) A)^2) =
        fun A => (accum r w k A)^2 + (2*w k)*(accum r w k A * r k A) +
          (w k)^2 * (r k A * r k A) := by
      funext A
      rw [show accum r w (k+1) A = accum r w k A + w k * r k A by
        simp [accum,Finset.sum_range_succ]]
      ring
    have ha := ig _ (ca.pow 2)
    have hd := (ig _ (ca.mul (hr k))).const_mul (2*w k)
    have he := (ig _ ((hr k).mul (hr k))).const_mul ((w k)^2)
    have ab := integral_add (ha.add hd) he
    have cd := integral_add ha hd
    simp only [Pi.add_apply,Pi.pow_apply,Pi.mul_apply] at ab cd
    rw [e,ab,cd,integral_const_mul,
        integral_const_mul,a,b,ih]
    simp only [dot,sum,show shift w 0 k = w k by simp [shift]]
    ring

lemma trim (w : ℕ → ℝ) (N : ℕ) (hw : ∀ i ≥ N, w i = 0) (h : ℕ) :
    corr w N h = dot w (shift w h) N := by
  unfold corr dot
  simp only [sum,hw _ (show N+4 ≥ N by omega),hw _ (show N+3 ≥ N by omega),
    hw _ (show N+2 ≥ N by omega),hw _ (show N+1 ≥ N by omega),hw N le_rfl,zero_mul,add_zero]
end
end Recovery
