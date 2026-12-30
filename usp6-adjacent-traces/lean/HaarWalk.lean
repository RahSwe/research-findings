import Powers
import Determinant
/- SPDX-License-Identifier: Apache-2.0
RahSwe. From the polynomial Haar formula to the signed determinant walk. -/
namespace OMA.USp.Rows
open MvPolynomial MeasureTheory Matrix OMA.S_oeis_a138540
noncomputable section
set_option maxHeartbeats 2000000
def joint (ns : List ℕ) := aeval Ax (mixedP ns)
lemma jump (x y z : ℤ) (n : ℕ) :
    row x y z * tot n =
    row (x+n) y z + row (x-n) y z + row x (y+n) z +
    row x (y-n) z + row x y (z+n) + row x y (z-n) := by
  unfold row tot
  linear_combination U 1 y * U 2 z * slide 0 x n + U 0 x * U 2 z * slide 1 y n +
    U 0 x * U 1 y * slide 2 z n

lemma integrateRow (ns : List ℕ) (x y z : ℤ) :
    Lam (Dl * row x y z * joint ns) = (walk (ns.map Nat.cast) x y z : ℚ) := by
  induction ns generalizing x y z with
  | nil => simp [joint,mixedP,terminal,walk]
  | cons n ns ih =>
    have e : joint (n::ns) = tot n * joint ns := by
      simp only [joint,mixedP,List.map_cons,List.prod_cons,map_mul,expand]
    rw [e,← mul_assoc, mul_assoc Dl _ (tot n),jump]
    simp only [mul_add,add_mul,Lam_add,ih,List.map_cons,walk,Int.cast_add]

theorem signedMoment (ns : List ℕ) : Jf (mixedP ns) = (M (ns.map Nat.cast) : ℚ) := by
  let l := ns.map (Nat.cast : ℕ → ℤ)
  change Lam (Dl^2 * joint ns) / 6 = (walk l 1 2 3 : ℚ)
  rw [sq]
  conv_lhs => arg 1; arg 1; arg 1; arg 2; rw [vand]
  simp only [mul_add,mul_sub,sub_mul,add_mul,Lam_add,Lam_sub,integrateRow]
  change ((walk l 1 2 3 : ℚ) - walk l 1 3 2 - walk l 2 1 3 + walk l 2 3 1 +
    walk l 3 1 2 - walk l 3 2 1) / 6 = _
  rw [(swaps l 2 3 1).1,(swaps l 2 1 3).2,(swaps l 1 3 2).1,
      (swaps l 1 2 3).1,(swaps l 1 2 3).2]
  push_cast
  ring

theorem haarWalk [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
    [μ.IsHaarMeasure] [IsProbabilityMeasure μ] (ns : List ℕ) :
    ∫ A : USp6, (ns.map (fun k => trace (mat A ^ k))).prod ∂μ =
      (M (ns.map Nat.cast) : ℂ) := by
  rw [mixedHaar μ ns,signedMoment]
  simp
#print axioms haarWalk
end
end OMA.USp.Rows
