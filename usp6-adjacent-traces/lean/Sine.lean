import Weyl
import Moments
/- SPDX-License-Identifier: Apache-2.0
RahSwe. Signed Chebyshev rows and semicircle orthogonality. -/
namespace OMA.USp.Rows
open MvPolynomial
noncomputable section
set_option maxHeartbeats 2000000
abbrev P := MvPolynomial (Fin 3) ℚ
def U (i : Fin 3) (n : ℤ) : P :=
  Polynomial.aeval (X i : P) (Polynomial.Chebyshev.S ℚ (n-1))
def T (i : Fin 3) (n : ℤ) : P :=
  Polynomial.aeval (X i : P) (Polynomial.Chebyshev.C ℚ n)
open Polynomial.Chebyshev
variable (i j : Fin 3)
@[simp] lemma u0 : U i 0 = 0 := by simp [U]
@[simp] lemma u1 : U i 1 = 1 := by simp [U]
@[simp] lemma u2 : U i 2 = X i := by norm_num [U]
@[simp] lemma u3 : U i 3 = X i ^ 2 - 1 := by norm_num [U,S_two]
lemma uneg (n : ℤ) : U i (-n) = -U i n := by simp only [U,S_neg_sub_one,map_neg]
lemma step (n : ℤ) : U i (n+1) = X i * U i n - U i (n-1) := by
  unfold U
  rw [show n+1-1 = n-1+1 by omega, S_add_one,map_sub,map_mul,Polynomial.aeval_X]
lemma twice (n : ℤ) : U i (n+2) = X i * U i (n+1) - U i n := by
  simpa [add_assoc] using step i (n+1)
lemma tstep (n : ℤ) : T i (n+2) = X i * T i (n+1) - T i n := by
  simp only [T,C_add_two,map_sub,map_mul,Polynomial.aeval_X]
lemma slide (m : ℤ) (n : ℕ) :
    T i n * U i m = U i (m+n) + U i (m-n) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [T,map_ofNat,two_mul]
  | one => simp [T, step i m]
  | more n h k =>
    push_cast at *
    rw [tstep,sub_mul,mul_assoc,k,h,show m+(n+2:ℤ)=m+n+2 by omega,
      twice,show m-(n+2:ℤ)=m-(n+1:ℤ)-1 by omega,
      show m+(n+1:ℤ)=m+n+1 by omega]
    have e := step i (m-(n+1:ℤ))
    rw [show m-(n+1:ℤ)+1=m-n by omega] at e
    linear_combination -e

lemma other (h : i ≠ j) (n : ℤ) : pderiv i (U j n) = 0 := by
  have a (k : ℕ) : pderiv i (U j k) = 0 := by
    induction k using Nat.twoStepInduction with
    | zero | one => simp
    | more k h₁ h₂ =>
      push_cast at *
      rw [twice,map_sub,Derivation.leibniz,h₁,h₂,pderiv_X_of_ne (Ne.symm h)]
      simp
  rcases n with k|k
  · exact a k
  · rw [show Int.negSucc k = -((k+1:ℕ):ℤ) by omega,uneg,map_neg,a,neg_zero]

lemma diff (n : ℕ) :
    (4-X i^2)*pderiv i (U i (n+1:ℤ)) =
    C (2*((n:ℚ)+1))*U i n - C (n:ℚ)*X i*U i (n+1:ℤ) := by
  induction n using Nat.twoStepInduction with
  | zero | one => norm_num <;> simp [map_ofNat,pow_two]
  | more n h k =>
    push_cast at *
    generalize (n:ℤ) = m at *
    rw [show m+2+1=m+1+2 by omega, twice i (m+1),
        show m+1+1=m+2 by omega] at *
    simp only [map_sub,Derivation.leibniz,pderiv_X,Pi.single_eq_same,smul_eq_mul]
    simp only [map_add,map_mul,map_one,map_ofNat] at *
    linear_combination X i * k - h - 2 * (C (n:ℚ) + 1) * twice i m

lemma ortho (B : P) (hb : pderiv i B = 0) (n : ℤ) :
    Lam (U i n * B) = (s n 1 : ℚ) * Lam B := by
  have vanish (k : ℕ) : Lam (U i (k+2:ℤ) * B) = 0 := by
    have recu (m : ℕ) :
        ((m:ℚ)+3) * Lam (U i (m+2:ℤ) * B) =
        ((m:ℚ)-1) * Lam (U i m * B) := by
      have e := Lam_ibp i (U i (m+1:ℤ) * B)
      rw [show (4-X i^2)*pderiv i (U i (m+1:ℤ)*B)-3*X i*(U i (m+1:ℤ)*B) =
          C ((m:ℚ)-1)*(U i m*B) - C ((m:ℚ)+3)*(U i (m+2:ℤ)*B) by
            simp only [Derivation.leibniz,hb,smul_eq_mul,map_add,map_sub,map_one,map_ofNat]
            have a := diff i m
            simp only [map_add,map_mul,map_one,map_ofNat] at a
            linear_combination B*a + (C (m:ℚ)+3)*B*twice i m,
          Lam_sub,Lam_C_mul,Lam_C_mul] at e
      exact (sub_eq_zero.mp e).symm
    induction k using Nat.twoStepInduction with
    | zero => simpa [Lam_zero] using recu 0
    | one => have e := recu 1; norm_num at e ⊢; exact e
    | more k h _ =>
      have e := recu (k+2)
      push_cast at e ⊢
      rw [h,mul_zero] at e
      exact (mul_eq_zero.mp e).resolve_left (by positivity)
  have pos (k : ℕ) : Lam (U i k * B) = (s k 1 : ℚ) * Lam B := by
    match k with
    | 0 => simp [s,Lam_zero]
    | 1 => simp [s]
    | k+2 =>
      push_cast
      rw [vanish]
      simp [s,show (k:ℤ)+2 ≠ 1 by omega,show (k:ℤ)+2 ≠ -1 by omega]
  rcases n with k|k
  · exact pos k
  · rw [show Int.negSucc k = -((k+1:ℕ):ℤ) by omega,uneg,neg_mul,Lam_neg,pos]
    have e : s (-((k+1:ℕ):ℤ)) 1 = -s ((k+1:ℕ):ℤ) 1 := by
      generalize ((k+1:ℕ):ℤ) = t
      simp only [s,beq_iff_eq]; split_ifs <;> omega
    rw [e,Int.cast_neg,neg_mul]

lemma pair (B : P) (hb : pderiv i B = 0) (n k : ℤ) (hk : k=1 ∨ k=2 ∨ k=3) :
    Lam ((U i n * U i k) * B) = (s n k : ℚ) * Lam B := by
  have two (m : ℤ) : U i m * U i 2 = U i (m+1) + U i (m-1) := by
    rw [u2,step]; ring
  have three : U i n * U i 3 = U i (n+1+1) + U i n + U i (n-1-1) := by
    have e := two (n-1)
    rw [show n-1+1=n by omega] at e
    have f := two (n+1)
    rw [show n+1-1=n by omega] at f
    rw [u2] at e f
    rw [u3]
    have g := two n
    rw [u2] at g
    linear_combination X i * g + e + f
  rcases hk with rfl|rfl|rfl
  · rw [u1,mul_one,ortho i B hb]
  · have e : s n 2 = s (n+1) 1 + s (n-1) 1 := by
      simp only [s,beq_iff_eq]; split_ifs <;> omega
    rw [two,add_mul,Lam_add,ortho i B hb,ortho i B hb,e,Int.cast_add,add_mul]
  · have e : s n 3 = s (n+1+1) 1 + s n 1 + s (n-1-1) 1 := by
      simp only [s,beq_iff_eq]; split_ifs <;> omega
    simp only [three,add_mul,Lam_add,ortho i B hb,e,Int.cast_add]
end
end OMA.USp.Rows
