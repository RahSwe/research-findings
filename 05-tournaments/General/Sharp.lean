-- RahSwe | SPDX-License-Identifier: Apache-2.0
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! ## Alternating elimination and realization of skew matrices -/

open Module LinearMap
namespace Dice
noncomputable section
abbrev Form (E : Type) [AddCommGroup E] [Module ℚ E] := E →ₗ[ℚ] E →ₗ[ℚ] ℚ
def Skew {I : Type} (S : I → I → ℚ) := ∀ i j, S i j = -S j i
lemma diagonal {I : Type} {S : I → I → ℚ} (h : Skew S) (i : I) : S i i = 0 := by
  linarith [h i i]

theorem embed {q : ℕ} (s : Finset (Fin q)) :
    ∀ (E : Type) [AddCommGroup E] [Module ℚ E] [FiniteDimensional ℚ E]
      (B : Form E) (L : E →ₗ[ℚ] ℚ), Skew (fun x y => B x y) →
      (∀ x, L x = 0 → (∀ y, B x y = 0) → x = 0) →
      2 * (s.card / 2) ≤ finrank ℚ E →
      ∀ S : Fin q → Fin q → ℚ, Skew S → (∀ i, i ∉ s → ∀ j, S i j = 0) →
      ∃ z : Fin q → E, ∀ i j, B (z i) (z j) = S i j := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro E _ _ _ B L hb detect dim S hs supp
    by_cases zero : ∀ i j, S i j = 0
    · exact ⟨fun _ => 0, by simp [zero]⟩
    push Not at zero
    obtain ⟨i,j,p⟩ := zero
    have hi : i ∈ s := by by_contra h; exact p (supp i h j)
    have hj : j ∈ s := by by_contra h; apply p; rw [hs, supp j h, neg_zero]
    have hn : j ≠ i := by rintro rfl; exact p (diagonal hs _)
    let t := (s.erase i).erase j
    have ct : t.card + 2 = s.card := by
      have h := Finset.card_erase_add_one (Finset.mem_erase.mpr ⟨hn,hj⟩ : j ∈ s.erase i)
      unfold t
      have := Finset.card_erase_add_one hi
      omega
    obtain ⟨u,hu,lu⟩ : ∃ u, u ≠ 0 ∧ L u = 0 := by
      by_contra! h
      have inj : Function.Injective L := by
        apply LinearMap.ker_eq_bot.mp
        exact LinearMap.ker_eq_bot'.mpr (fun x hx => by by_contra h'; exact h x h' hx)
      have := finrank_le_finrank_of_injective inj
      rw [Module.finrank_self] at this
      omega
    obtain ⟨w,hw⟩ : ∃ w, B u w ≠ 0 := by
      by_contra! h
      exact hu (detect u lu h)
    let v := (B u w)⁻¹ • w
    have uv : B u v = 1 := by simp [v, hw]
    have vu : B v u = -1 := (hb v u).trans (by dsimp only; rw [uv])
    have uu : B u u = 0 := diagonal hb u
    have vv : B v v = 0 := diagonal hb v
    let F := (B u).prod (B v)
    let W := F.ker
    have orth (x : W) : B u x = 0 ∧ B v x = 0 := Prod.mk.inj (show (B u x, B v x) = (0,0) from x.property)
    let C : Form W := B.compl₁₂ W.subtype W.subtype
    have dc : ∀ x : W, L.domRestrict W x = 0 → (∀ y, C x y = 0) → x = 0 := by
      intro x hx h
      apply Subtype.ext
      apply detect _ hx
      intro y
      let z := y + B v y • u - B u y • v
      have hz : z ∈ W := by
        change (B u z, B v z) = (0,0)
        simp [z, uu, vv, uv, vu]
      have hy : B x z = 0 := h ⟨z,hz⟩
      have xu : B x u = 0 := (hb _ _).trans (by dsimp only; rw [(orth x).1,neg_zero])
      have xv : B x v = 0 := (hb _ _).trans (by dsimp only; rw [(orth x).2,neg_zero])
      simpa [z,xu,xv] using hy
    have dw : 2 * (t.card / 2) ≤ finrank ℚ W := by
      have h := F.range.finrank_le
      rw [finrank_prod, Module.finrank_self] at h
      have := F.finrank_range_add_finrank_ker
      unfold W
      omega
    let a := fun k => S k j / S i j
    let b := S i
    let R := fun k l => S k l - (a k * b l - b k * a l)
    have hr : Skew R := by
      intro k l
      unfold R
      rw [hs k l]
      ring
    have sr : ∀ k, k ∉ t → ∀ l, R k l = 0 := by
      intro k hk l
      simp only [t,Finset.mem_erase] at hk
      by_cases kj : k = j
      · subst k
        simp [R,a,b,diagonal hs j,show S j l = -S l j from hs j l]
        field_simp
        ring
      by_cases ki : k = i
      · subst k; simp [R,a,b,diagonal hs i,p]
      have out : k ∉ s := fun h => hk ⟨kj,ki,h⟩
      simp [R,a,b,supp k out,show S i k = 0 by rw [hs,supp k out,neg_zero]]
    obtain ⟨f,hf⟩ := ih t (Finset.ssubset_iff_of_subset
      ((Finset.erase_subset _ _).trans (Finset.erase_subset _ _)) |>.mpr
      ⟨j,hj,Finset.notMem_erase _ _⟩) W C (L.domRestrict W) (fun x y => hb x y) dc dw R hr sr
    refine ⟨fun k => (f k : E) + a k • u + b k • v, ?_⟩
    intro k l
    have kl : B (f k) (f l) = R k l := hf k l
    have ku : B (f k) u = 0 := (hb _ _).trans (by dsimp only; rw [(orth _).1,neg_zero])
    have kv : B (f k) v = 0 := (hb _ _).trans (by dsimp only; rw [(orth _).2,neg_zero])
    simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul,kl,ku,kv,
      (orth (f l)).1,(orth (f l)).2,uu,vv,uv,vu,R]
    ring
end
end Dice

/-! ## Moment constraints and the comparison form -/

namespace Dice
open Module
noncomputable section
abbrev Vec (m : ℕ) := Fin m → ℚ
def moments (m r : ℕ) : Vec m →ₗ[ℚ] Vec r where
  toFun x k := ∑ i, x i * (i.val : ℚ)^k.val
  map_add' x y := by ext; simp [add_mul,Finset.sum_add_distrib]
  map_smul' c x := by ext; simp [Finset.mul_sum,mul_assoc]
abbrev V (m r : ℕ) := (moments m r).ker

lemma dimV (m r : ℕ) : finrank ℚ (V m r) = m - r := by
  let T : V m r →ₗ[ℚ] Vec (m-r) :=
    LinearMap.pi fun i => (LinearMap.proj (⟨r+i.val, by omega⟩ : Fin m)).comp
      ((moments m m).domRestrict (V m r))
  have inj : Function.Injective T := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro x hx
    apply Subtype.ext
    let A := (Matrix.vandermonde (fun i : Fin m => (i.val : ℚ))).transpose
    have hu : IsUnit A := by
      rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero, show A = _ from rfl,
        Matrix.det_transpose, Matrix.det_vandermonde_ne_zero_iff]
      intro i j h
      dsimp only at h
      exact Fin.ext (by exact_mod_cast h)
    apply Matrix.mulVec_injective_of_isUnit hu
    change A.mulVec x.val = A.mulVec 0
    rw [Matrix.mulVec_zero]
    funext k
    have hk : moments m m x k = 0 := by
      by_cases h : k.val < r
      · exact congrFun (show moments m r x = 0 from x.property) ⟨k.val,h⟩
      let i : Fin (m-r) := ⟨k.val-r,by omega⟩
      have he : k = (⟨r+i.val, by dsimp [i]; omega⟩ : Fin m) := Fin.ext (by dsimp [i]; omega)
      rw [he]
      exact congrFun hx i
    simpa [A,Matrix.mulVec,dotProduct,moments,Matrix.vandermonde_apply,mul_comm] using hk
  have up := LinearMap.finrank_le_finrank_of_injective inj
  have low := (moments m r).finrank_range_add_finrank_ker
  have bd := (moments m r).range.finrank_le
  simp only [Vec,finrank_pi,Fintype.card_fin] at up low bd
  unfold V at *
  exact le_antisymm up (Nat.sub_le_iff_le_add.mpr (low.symm.trans_le ((Nat.add_comm _ _).trans_le (Nat.add_le_add_left bd _))))

def sign {m : ℕ} (i j : Fin m) : ℚ := (if j < i then 1 else 0) - (if i < j then 1 else 0)

def margin (m : ℕ) : Form (Vec m) where
  toFun x := {
    toFun := fun y => ∑ i, x i * ∑ j, sign i j * y j
    map_add' := by intros; simp [mul_add,Finset.sum_add_distrib]
    map_smul' := by
      intro c y
      simp only [RingHom.id_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring }
  map_add' := by intros; ext; simp [add_mul,Finset.sum_add_distrib]
  map_smul' := by intros; ext; simp [Finset.mul_sum,mul_assoc]

lemma anti (m : ℕ) : Skew (fun x y => margin m x y) := by
  intro x y
  simp only [margin,LinearMap.coe_mk,AddHom.coe_mk,Finset.mul_sum,← Finset.sum_neg_distrib]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by unfold sign; ring

def uniform (m : ℕ) : Vec m := fun _ => (m : ℚ)⁻¹

lemma row {m : ℕ} (i : Fin m) : ∑ j, sign i j = 2*(i.val : ℚ) + 1 - m := by
  simp only [sign,Finset.sum_sub_distrib,← Finset.sum_filter]
  rw [show Finset.univ.filter (fun j => j < i) = Finset.Iio i by ext; simp,
      show Finset.univ.filter (fun j => i < j) = Finset.Ioi i by ext; simp]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one,Fin.card_Iio,Fin.card_Ioi]
  rw [Nat.cast_sub (show i.val ≤ m - 1 by omega), Nat.cast_sub (show 1 ≤ m by have := i.isLt; omega),Nat.cast_one]
  ring

lemma cancel {m r : ℕ} (hr : 2 ≤ r) (x : V m r) : margin m x (uniform m) = 0 := by
  have h : moments m r x = 0 := x.property
  have a := congrFun h ⟨0,by omega⟩
  have b := congrFun h ⟨1,by omega⟩
  simp [moments] at a b
  change (∑ i, x.val i * ∑ j, sign i j * (m : ℚ)⁻¹) = 0
  simp only [← Finset.sum_mul,row]
  simp only [mul_add,mul_sub,← mul_assoc,mul_one, mul_right_comm (x.val _) (2:ℚ),
    Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.sum_mul,a,b]
  ring
end
end Dice

/-! ## The shift identity and radical detection -/

namespace Dice
noncomputable section
variable {n r : ℕ}

def shift (x : Vec (n+1)) : Vec (n+1) := Fin.cons 0 (fun i => x i.castSucc)

lemma preserve (x : V (n+1) r) (hx : x.val (Fin.last n) = 0) :
    shift x.val ∈ V (n+1) r := by
  change moments (n+1) r (shift x.val) = 0
  funext k
  have vanish (l : ℕ) (hl : l < r) : ∑ i : Fin n, x.val i.castSucc * (i.val : ℚ)^l = 0 := by
    have e := congrFun (show moments (n+1) r x.val = 0 from x.property) ⟨l,hl⟩
    simpa [moments,Fin.sum_univ_castSucc,hx] using e
  change (∑ i, shift x.val i * (i.val : ℚ)^k.val) = 0
  rw [Fin.sum_univ_succ]
  simp only [shift,Fin.cons_zero,Fin.cons_succ,zero_mul,zero_add,Fin.val_succ,Nat.cast_add,
    Nat.cast_one,add_pow,one_pow,mul_one,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro l hl
  simp only [← mul_assoc,← Finset.sum_mul,vanish l (by have := Finset.mem_range.mp hl; omega),zero_mul]

lemma adjacent (i : Fin n) (x : Vec (n+1)) :
    (∑ j, sign i.succ j * x j) - (∑ j, sign i.castSucc j * x j) =
      x i.castSucc + x i.succ := by
  have eq (j : Fin (n+1)) : sign i.succ j - sign i.castSucc j =
      (if i.castSucc = j then 1 else 0) + (if i.succ = j then 1 else 0) := by
    unfold sign
    simp only [Fin.lt_def, Fin.ext_iff, Fin.val_succ, Fin.val_castSucc]
    split_ifs <;> first | (norm_num; done) | omega
  rw [← Finset.sum_sub_distrib]
  simp only [← sub_mul,eq,add_mul,ite_mul,one_mul,zero_mul,Finset.sum_add_distrib]
  simp

lemma energy (x : Vec (n+1)) (hx : x (Fin.last n) = 0) :
    2 * margin (n+1) (shift x) x = ∑ i, (x i + shift x i)^2 := by
  have step : margin (n+1) (shift x) x = ∑ i : Fin n, x i.castSucc * (x i.castSucc + x i.succ) := by
    rw [← sub_zero (margin _ _ _), ← diagonal (anti _) x]
    change (∑ i, shift x i * ∑ j, sign i j * x j) - (∑ i, x i * ∑ j, sign i j * x j) = _
    rw [Fin.sum_univ_succ,Fin.sum_univ_castSucc (fun i => x i * ∑ j, sign i j * x j)]
    simp only [shift,Fin.cons_zero,Fin.cons_succ,hx,zero_mul,zero_add,add_zero]
    rw [← Finset.sum_sub_distrib]
    simp only [← mul_sub,adjacent]
  have same : (∑ i : Fin n, (x i.castSucc)^2) = x 0 ^ 2 + ∑ i : Fin n, (x i.succ)^2 := by
    have e := (Fin.sum_univ_castSucc (fun i => x i ^ 2)).symm.trans (Fin.sum_univ_succ _)
    rw [hx,show (0:ℚ)^2 = 0 by norm_num,add_zero] at e
    exact e
  rw [step, Fin.sum_univ_succ (fun i => (x i + shift x i)^2)]
  simp only [shift,Fin.cons_zero,Fin.cons_succ,add_zero,add_sq,mul_add,Finset.sum_add_distrib,
    ← pow_two]
  have swap (i : Fin n) := mul_comm (x i.succ) (x i.castSucc)
  simp only [mul_assoc,swap, ← Finset.mul_sum]
  linarith

lemma detect (x : V (n+1) r) (hx : x.val (Fin.last n) = 0)
    (h : ∀ y : V (n+1) r, margin _ x.val y.val = 0) : x = 0 := by
  have van : margin _ (shift x.val) x.val = 0 :=
    (anti _ _ _).trans (by dsimp only; rw [h ⟨_,preserve x hx⟩,neg_zero])
  have e := energy x.val hx
  rw [van,mul_zero] at e
  have all := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)).mp e.symm
  have recu (i) : x.val i + shift x.val i = 0 := sq_eq_zero_iff.mp (all i (Finset.mem_univ _))
  apply Subtype.ext
  funext i
  change x.val i = 0
  induction i using Fin.induction with
  | zero => simpa [shift] using recu 0
  | succ i ih => simpa [shift,ih] using recu i.succ
end
end Dice

/-! ## An invertible even principal block -/

namespace Dice
open Matrix Module
noncomputable section

def Tournament {q : ℕ} (S : Fin q → Fin q → ℚ) :=
  Skew S ∧ ∀ i j, i ≠ j → S i j = 1 ∨ S i j = -1

lemma invert {d : ℕ} (hd : Even d) {S : Fin d → Fin d → ℚ} (hs : Tournament S) :
    IsUnit (Matrix.of S) := by
  let A : Matrix (Fin d) (Fin d) ℤ :=
    Matrix.of fun i j => if i = j then 0 else if S i j = 1 then 1 else -1
  let J : Matrix (Fin d) (Fin d) (ZMod 2) := Matrix.of fun _ _ => 1
  have two : (1:ZMod 2) + 1 = 0 := by decide
  have red : (Int.castRingHom (ZMod 2)).mapMatrix A = 1 + J := by
    ext i j
    change ((if i = j then 0 else if S i j = 1 then 1 else -1 : ℤ) : ZMod 2) =
      (1 : Matrix (Fin d) (Fin d) (ZMod 2)) i j + 1
    rw [Matrix.one_apply]
    have neg : (-1:ZMod 2) = 1 := by decide
    split_ifs <;> simp [two,neg]
  have jj : J * J = 0 := by
    obtain ⟨k,h⟩ := hd
    ext i j
    simp [J,Matrix.mul_apply,h,← two_mul,show (2:ZMod 2) = 0 by decide]
  have plus : J + J = 0 := by ext; simp [J,two]
  have sq : (1 + J) * (1 + J) = 1 := by
    rw [add_mul,one_mul,mul_add,mul_one,jj,add_zero,add_assoc,plus,add_zero]
  have nz : A.det ≠ 0 := by
    intro e
    have h := congrArg (Int.castRingHom (ZMod 2)) e
    rw [RingHom.map_det,red,map_zero] at h
    have hh := congrArg Matrix.det sq
    rw [Matrix.det_mul,h,zero_mul,Matrix.det_one] at hh
    exact zero_ne_one hh
  have liftA : (Int.castRingHom ℚ).mapMatrix A = Matrix.of S := by
    ext i j
    change ((if i = j then 0 else if S i j = 1 then 1 else -1 : ℤ) : ℚ) = S i j
    by_cases h : i = j
    · subst j; simp [diagonal hs.1 i]
    rcases hs.2 i j h with e|e <;> norm_num [h,e]
  rw [← liftA, Matrix.isUnit_iff_isUnit_det,← RingHom.map_det,isUnit_iff_ne_zero]
  simpa using nz

theorem necessary {q : ℕ} {S : Fin q → Fin q → ℚ} (hs : Tournament S)
    {E : Type} [AddCommGroup E] [Module ℚ E] [FiniteDimensional ℚ E]
    (B : Form E) (x : Fin q → E) {c : ℚ} (hc : 0 < c)
    (h : ∀ i j, B (x i) (x j) = c * S i j) :
    2 * (q / 2) ≤ finrank ℚ E := by
  let d := 2 * (q / 2)
  let f := Fin.castLE (show d ≤ q by unfold d; omega)
  let T := fun i j => S (f i) (f j)
  have ht : Tournament T := ⟨fun i j => hs.1 _ _,fun i j ne =>
    hs.2 _ _ (fun e => ne (Fin.castLE_injective _ e))⟩
  have u := invert (even_two_mul (q / 2)) ht
  have li : LinearIndependent ℚ (fun i => x (f i)) := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg
    suffices g = 0 by simp [this]
    apply Matrix.mulVec_injective_of_isUnit u
    rw [Matrix.mulVec_zero]
    funext i
    apply mul_left_cancel₀ hc.ne'
    have hh := congrArg (B (x (f i))) hg
    simp only [map_sum,map_smul,smul_eq_mul,h,map_zero] at hh
    change c * (∑ j, T i j * g j) = c * 0
    rw [mul_zero,Finset.mul_sum,← hh]
    exact Finset.sum_congr rfl fun j _ => by unfold T; ring
  simpa [d] using li.fintype_card_le_finrank
end
end Dice

/-! ## Probability laws and the exact threshold -/

namespace Dice
open Module
noncomputable section
variable {q m r : ℕ} {S : Fin q → Fin q → ℚ}

/-- All scores have positive rational probability. The same positive scale
multiplies every entry of S, including both directions of every comparison. -/
def Realizes (m r : ℕ) (S : Fin q → Fin q → ℚ) : Prop :=
  ∃ (p : Fin q → Vec m) (c : ℚ), 0 < c ∧
    (∀ i j, 0 < p i j) ∧ (∀ i, ∑ j, p i j = 1) ∧
    (∀ i, moments m r (p i) = moments m r (uniform m)) ∧
    ∀ i j, margin m (p i) (p j) = c * S i j

def restricted (m r : ℕ) : Form (V m r) :=
  (margin m).compl₁₂ (V m r).subtype (V m r).subtype

lemma center (hr : 2 ≤ r) (x y : V m r) (a : ℚ) :
    margin m (uniform m + a • x.val) (uniform m + a • y.val) =
      a^2 * restricted m r x y := by
  have uu : margin m (uniform m) (uniform m) = 0 := diagonal (anti m) _
  have uy : margin m (uniform m) y.val = 0 :=
    (anti m _ _).trans (by dsimp only; rw [cancel hr y,neg_zero])
  change _ = a^2 * margin m x.val y.val
  simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul,uu,uy,cancel hr x]
  ring

lemma small (hm : 0 < m) (x : Fin q → Vec m) :
    ∃ a : ℚ, 0 < a ∧ ∀ i j, 0 < (uniform m + a • x i) j := by
  let D := 1 + ∑ i, ∑ j, |x i j|
  have hd : 0 < D := by unfold D; positivity
  have hu : 0 < (m : ℚ)⁻¹ := by positivity
  refine ⟨(m : ℚ)⁻¹ / D, div_pos hu hd, ?_⟩
  intro i j
  have h₁ : |x i j| ≤ ∑ k, |x i k| :=
    Finset.single_le_sum (fun k _ => abs_nonneg (x i k)) (Finset.mem_univ _)
  have h₂ : (∑ k, |x i k|) ≤ ∑ l, ∑ k, |x l k| :=
    Finset.single_le_sum (fun l _ => Finset.sum_nonneg fun k _ => abs_nonneg (x l k)) (Finset.mem_univ _)
  have h : 0 < D + x i j := by unfold D; linarith [neg_le_abs (x i j)]
  change 0 < (m : ℚ)⁻¹ + (m : ℚ)⁻¹ / D * x i j
  have hp := mul_pos (div_pos hu hd) h
  rw [mul_add,div_mul_cancel₀ _ hd.ne'] at hp
  exact hp

theorem upper (hr : 2 ≤ r) (hs : Skew S) (hm : r + 2 * (q / 2) ≤ m) :
    Realizes m r S := by
  cases m with
  | zero => omega
  | succ n =>
    let L : V (n+1) r →ₗ[ℚ] ℚ := (LinearMap.proj (Fin.last n)).domRestrict (V (n+1) r)
    have dim : 2 * ((Finset.univ : Finset (Fin q)).card / 2) ≤ finrank ℚ (V (n+1) r) := by
      rw [Finset.card_fin,dimV]
      omega
    obtain ⟨x,hx⟩ := embed Finset.univ (V (n+1) r) (restricted _ _) L
      (fun x y => anti _ x.val y.val) (fun x h e => detect x h e) dim S hs (by simp)
    obtain ⟨a,ha,hpos⟩ := small (Nat.succ_pos n) (fun i => (x i).val)
    let p := fun i => uniform (n+1) + a • (x i).val
    have matchMom (i) : moments (n+1) r (p i) = moments (n+1) r (uniform _) := by
      have h : moments (n+1) r (x i).val = 0 := (x i).property
      simp [p,h]
    refine ⟨p,a^2,by positivity,hpos,?_,matchMom,?_⟩
    · intro i
      have e := congrFun (matchMom i) ⟨0,by omega⟩
      have ne : ((n+1 : ℕ) : ℚ) ≠ 0 := by positivity
      simp only [moments,LinearMap.coe_mk,AddHom.coe_mk,pow_zero,mul_one,uniform,
        Finset.sum_const,Finset.card_fin,nsmul_eq_mul,mul_inv_cancel₀ ne] at e
      exact e
    · intro i j
      exact (center hr (x i) (x j) a).trans (by rw [hx])

theorem lower (hq : 2 ≤ q) (hr : 2 ≤ r) (hs : Tournament S) (h : Realizes m r S) :
    r + 2 * (q / 2) ≤ m := by
  obtain ⟨p,c,hc,_,_,hp,hg⟩ := h
  let x : Fin q → V m r := fun i => ⟨p i - uniform m, by
    change moments m r (p i - uniform m) = 0
    rw [map_sub,hp,sub_self]⟩
  have e (i j) : restricted m r (x i) (x j) = c * S i j := by
    have eq (k) : uniform m + (1:ℚ) • (x k).val = p k := by simp [x]
    have h' := center hr (x i) (x j) 1
    rw [eq,eq,hg,one_pow,one_mul] at h'
    exact h'.symm
  have dim := necessary hs (restricted m r) x hc e
  rw [dimV] at dim
  omega

theorem sharp (hq : 2 ≤ q) (hr : 2 ≤ r) (hs : Tournament S) :
    Realizes m r S ↔ r + 2 * (q / 2) ≤ m :=
  ⟨lower hq hr hs, upper hr hs.1⟩
end
end Dice

#print axioms Dice.sharp
#print axioms Dice.upper
