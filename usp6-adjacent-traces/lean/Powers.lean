import Sine
import Mixed
/- SPDX-License-Identifier: Apache-2.0
RahSwe. Factor the reciprocal recurrence into three quadratic recurrences. -/
namespace OMA.USp.Rows
open MvPolynomial
noncomputable section
set_option maxHeartbeats 3000000
def tot (n : ℤ) := T 0 n + T 1 n + T 2 n
def rel (x y z : P) (f : ℤ → P) (m : ℤ) :=
  f m - (x+y+z)*f (m-1) + (3+x*y+x*z+y*z)*f (m-2)
  - (x*y*z+2*(x+y+z))*f (m-3) + (3+x*y+x*z+y*z)*f (m-4)
  - (x+y+z)*f (m-5) + f (m-6)
lemma quadratic (i : Fin 3) (y z : P) (m : ℤ) : rel (X i) y z (T i) m = 0 := by
  have e (k : ℤ) : T i (m-k) = X i * T i (m-(k+1)) - T i (m-(k+2)) := by
    simpa only [show m-(k+2)+2=m-k by omega,show m-(k+2)+1=m-(k+1) by omega]
      using tstep i (m-(k+2))
  have a := e 0
  have b := e 1
  have c := e 2
  have d := e 3
  have g := e 4
  norm_num at a b c d g
  unfold rel
  linear_combination a - (y+z)*b + (2+y*z)*c - (y+z)*d + g

lemma totalRel (m : ℤ) : rel (X 0) (X 1) (X 2) tot m = 0 := by
  have a := quadratic 0 (X 1) (X 2) m
  have b := quadratic 1 (X 0) (X 2) m
  have c := quadratic 2 (X 0) (X 1) m
  unfold rel at *
  unfold tot
  linear_combination a + b + c

lemma totGap (n k : ℕ) (h : 1 ≤ k ∧ k ≤ 6) :
    tot (min (gap (n+4) k) (n+3) : ℕ) = tot ((n:ℤ)+4-k) := by
  rw [min_eq_left (show gap (n+4) k ≤ n+3 by unfold gap; omega)]
  unfold gap tot T
  simp only [Polynomial.Chebyshev.C_natAbs,show (k:ℤ)-↑(n+4:ℕ) = -((n:ℤ)+4-k) by omega,
    Polynomial.Chebyshev.C_neg]

lemma expand (n : ℕ) : aeval Ax (powerP n) = tot n := by
  induction n using Nat.strong_induction_on with
  | h m ih =>
    match m with
    | 0 | 1 | 2 | 3 =>
      norm_num [tot,T,powerP,Ax,Polynomial.Chebyshev.C_two,
        show Polynomial.Chebyshev.C ℚ 3 = Polynomial.X * Polynomial.Chebyshev.C ℚ 2 - Polynomial.X by simpa using Polynomial.Chebyshev.C_add_two ℚ 1,map_ofNat] <;> ring
    | n+4 =>
      rw [powerP,map_neg,map_sum]
      have e (k : ℕ) (hk : k ∈ Finset.range 6) :
          aeval Ax (coefP (k+1) * powerP (min (gap (n+4) (k+1)) (n+3))) =
          aeval Ax (coefP (k+1)) * tot ((n:ℤ)+4-↑(k+1:ℕ)) := by
        have := Finset.mem_range.mp hk
        rw [map_mul,ih _ (by omega),totGap n _ (by omega)]
      rw [Finset.sum_congr rfl e]
      have a := totalRel ((n:ℤ)+4)
      unfold rel at a
      rw [add_sub_cancel_right] at a
      simp only [Finset.sum_range_succ,Finset.sum_range_zero]
      norm_num [coefP,Ax,map_ofNat]
      linear_combination -a
end
end OMA.USp.Rows
