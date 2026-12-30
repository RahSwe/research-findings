import Mathlib
import Bridge
/- SPDX-License-Identifier: Apache-2.0
RahSwe. Real optimization and the limiting constant. -/
noncomputable section
namespace Recovery
open Filter Topology
def admissible (N : ℕ) (w : ℕ → ℝ) := (∀ i ≥ N, w i = 0) ∧ sum w N = 1
def best (f : ℕ → (ℕ → ℝ) → ℝ) (N : ℕ) :=
  sInf {y | ∃ w, admissible N w ∧ y = f N w}
def taper (N : ℕ) (i : ℕ) : ℝ :=
  (pad N (parabola N) i : ℝ) / (↑(sum (pad N (parabola N)) N : ℤ) : ℝ)

lemma castSum (v : ℕ → ℤ) (d : ℝ) (L : ℕ) :
    sum (fun i => (v i : ℝ) / d) L = (↑(sum v L : ℤ) : ℝ) / d := by
  induction L with
  | zero => simp [sum]
  | succ k ih => rw [sum,ih,sum,Int.cast_add,add_div]

lemma castCorr (v : ℕ → ℤ) (d : ℝ) (N h : ℕ) :
    corr (fun i => (v i : ℝ) / d) N h = (↑(corr v N h : ℤ) : ℝ) / d^2 := by
  unfold corr dot
  rw [← castSum]
  congr 1
  funext i
  simp only [shift,Int.cast_mul]
  split <;> simp [div_mul_div_comm,pow_two]

lemma scaleRisk (v : ℕ → ℤ) (d : ℝ) (N : ℕ) :
    risk (fun i => (v i : ℝ) / d) N = (↑(risk v N : ℤ) : ℝ) / d^2 := by
  simp only [risk,castCorr]
  push_cast
  ring

lemma upperReal (N : ℕ) (hN : 5 ≤ N) :
    admissible N (taper N) ∧ (N:ℝ)^3 * risk (taper N) N ≤ 840 := by
  let v := pad N (parabola N)
  have m : (0:ℝ) < (↑(sum v N : ℤ) : ℝ) := by
    have e : 6 * (↑(sum v N : ℤ) : ℝ) = (N:ℝ)*(N+1)*(N+2) := by exact_mod_cast weightSum N
    have : (0:ℝ) < N := by exact_mod_cast (show 0<N by omega)
    have : 0 < (N:ℝ)*(N+1)*(N+2) := by positivity
    linarith
  refine ⟨⟨fun i hi => by simp [taper,pad,not_lt.mpr hi], ?_⟩, ?_⟩
  · unfold taper
    rw [castSum,div_self m.ne']
  · have h := finiteUpper N 9 (by decide) hN
    dsimp only at h
    rw [link _ _ _ (by decide)] at h
    unfold taper
    rw [scaleRisk,← mul_div_assoc,div_le_iff₀ (pow_pos m 2)]
    exact_mod_cast h

lemma sandwich (f : ℕ → (ℕ → ℝ) → ℝ)
    (hf : ∀ N w, admissible N w → f N w = risk w N)
    (N : ℕ) (hN : 5 ≤ N) :
    840 / (1 + 5 / (N:ℝ))^3 ≤ (N:ℝ)^3 * best f N ∧
    (N:ℝ)^3 * best f N ≤ (N:ℝ)^3 * f N (taper N) ∧
    (N:ℝ)^3 * f N (taper N) ≤ 840 := by
  have hn : (0:ℝ) < N := by exact_mod_cast (show 0<N by omega)
  let A := {y | ∃ w, admissible N w ∧ y = f N w}
  have low : 840 / ((N:ℝ)+5)^3 ∈ lowerBounds A := by
    rintro _ ⟨w,hw,rfl⟩
    rw [hf N w hw,div_le_iff₀ (by positivity),mul_comm]
    have h := sharpLower w N hw.1 hw.2
    push_cast at h
    have d : 0 < ((N:ℝ)+5)^3 - (N+5) := by
      nlinarith [pow_pos hn 3,sq_nonneg (N:ℝ)]
    have r := pos_of_mul_pos_right (lt_of_lt_of_le (by norm_num : (0:ℝ)<840) h) d.le
    nlinarith [mul_pos (show (0:ℝ)<N+5 by positivity) r]
  obtain ⟨ha,hb⟩ := upperReal N hN
  have mem : f N (taper N) ∈ A := ⟨_,ha,rfl⟩
  refine ⟨?_,mul_le_mul_of_nonneg_left (csInf_le ⟨_,low⟩ mem) (by positivity),by rwa [hf _ _ ha]⟩
  have lb := mul_le_mul_of_nonneg_left (le_csInf ⟨_,mem⟩ low) (pow_pos hn 3).le
  apply le_trans _ lb
  rw [show (1:ℝ)+5/N = (N+5)/N by field_simp,div_pow,div_div_eq_mul_div]
  exact le_of_eq (by ring)

theorem recoveryLimit (f : ℕ → (ℕ → ℝ) → ℝ)
    (hf : ∀ N w, admissible N w → f N w = risk w N) :
    Tendsto (fun N : ℕ => (N:ℝ)^3 * best f N) atTop (𝓝 840) ∧
    Tendsto (fun N : ℕ => (N:ℝ)^3 * f N (taper N)) atTop (𝓝 840) := by
  have hz : Tendsto (fun N : ℕ => 5 / (N:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hl : Tendsto (fun N : ℕ => 840 / (1 + 5 / (N:ℝ))^3) atTop (𝓝 840) := by
    simpa [Pi.div_def, Pi.pow_def, Pi.add_def] using (tendsto_const_nhds (x := (840:ℝ))).div
      (((tendsto_const_nhds (x := (1:ℝ))).add hz).pow 3) (by norm_num)
  constructor <;> apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hl tendsto_const_nhds <;>
    filter_upwards [eventually_ge_atTop 5] with N hN <;>
    obtain ⟨a,b,c⟩ := sandwich f hf N hN
  · exact a
  · exact b.trans c
  · exact a.trans b
  · exact c
#print axioms recoveryLimit
end Recovery
