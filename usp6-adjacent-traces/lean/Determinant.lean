import Sine
/- SPDX-License-Identifier: Apache-2.0
RahSwe. Expand one Vandermonde and pair independent coordinates. -/
namespace OMA.USp.Rows
open MvPolynomial
noncomputable section
set_option maxHeartbeats 2500000
def row (x y z : ℤ) := U 0 x * U 1 y * U 2 z
lemma vand : Dl = row 1 2 3 - row 1 3 2 - row 2 1 3 + row 2 3 1 +
    row 3 1 2 - row 3 2 1 := by
  simp [row,Dl]; ring

lemma product (x y z a b c : ℤ) (ha : a=1 ∨ a=2 ∨ a=3)
    (hb : b=1 ∨ b=2 ∨ b=3) (hc : c=1 ∨ c=2 ∨ c=3) :
    Lam (row a b c * row x y z) = (s x a : ℚ) * s y b * s z c := by
  have one : Lam 1 = 1 := by
    simpa [mono,mom] using Lam_mono 0 0 0
  rw [show row a b c * row x y z =
    (U 0 x * U 0 a) * ((U 1 y * U 1 b) * ((U 2 z * U 2 c) * 1)) by unfold row; ring,
    pair 0 _ _ x a ha,pair 1 _ _ y b hb,pair 2 _ _ z c hc,one]
  · ring
  all_goals simp [Derivation.leibniz,other 0 1 (by decide),other 0 2 (by decide),
    other 1 2 (by decide)]

lemma dropGuard (x y z : ℤ) : det x y z =
    s x 1 * minor y z 2 3 - s x 2 * minor y z 1 3 + s x 3 * minor y z 1 2 := by
  have off (a : ℤ) (h : a.natAbs > 3) : s a 1 = 0 ∧ s a 2 = 0 ∧ s a 3 = 0 := by
    simp only [s,beq_iff_eq]; split_ifs <;> omega
  unfold det
  split
  · rename_i h
    simp only [Bool.or_eq_true,decide_eq_true_eq] at h
    rcases h with (h|h)|h <;> obtain ⟨a,b,c⟩ := off _ h <;> simp [minor,a,b,c]
  · rfl

lemma terminal (x y z : ℤ) : Lam (Dl * row x y z) = (det x y z : ℚ) := by
  rw [vand,dropGuard]
  simp only [sub_mul,add_mul,Lam_add,Lam_sub,minor,Int.cast_add,Int.cast_sub,Int.cast_mul]
  repeat rw [product _ _ _ _ _ _ (by decide) (by decide) (by decide)]
  ring

lemma swaps (ns : List ℤ) (x y z : ℤ) :
    walk ns y x z = -walk ns x y z ∧ walk ns x z y = -walk ns x y z := by
  induction ns generalizing x y z with
  | nil => simp only [walk,dropGuard,minor]; constructor <;> ring
  | cons k ks ih =>
    simp only [walk]
    constructor
    · rw [(ih x (y+k) z).1,(ih x (y-k) z).1,(ih (x+k) y z).1,
          (ih (x-k) y z).1,(ih x y (z+k)).1,(ih x y (z-k)).1]; ring
    · rw [(ih (x+k) y z).2,(ih (x-k) y z).2,(ih x y (z+k)).2,
          (ih x y (z-k)).2,(ih x (y+k) z).2,(ih x (y-k) z).2]; ring
end
end OMA.USp.Rows
