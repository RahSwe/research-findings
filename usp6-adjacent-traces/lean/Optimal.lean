import Std
open Lean.Grind Std
namespace Recovery
variable {R : Type} [CommRing R]
attribute [local instance] Semiring.natCast
def sum (f : Nat → R) : Nat → R
| 0 => 0
| k+1 => sum f k + f k

def shift (w : Nat → R) (h i : Nat) := if i < h then 0 else w (i-h)
def err (w : Nat → R) (h i : Nat) := w i - shift w h i
def axis (L i : Nat) : R := 2*(i:R)+1-(L:R)
def dot (u v : Nat → R) (L : Nat) := sum (fun i => u i * v i) L
def cost (w : Nat → R) (N h : Nat) := dot (err w h) (err w h) (N+5)
def corr (w : Nat → R) (N h : Nat) := dot w (shift w h) (N+5)
def risk (w : Nat → R) (N : Nat) :=
  26*corr w N 0 - 18*corr w N 1 - 2*corr w N 2 - 4*corr w N 4 - 2*corr w N 5
set_option maxHeartbeats 1000000

theorem axisSum (L k : Nat) :
  3 * dot (axis L : Nat → R) (axis L) k =
  (k:R)*(4*(k:R)^2 - 6*(L:R)*k + 3*(L:R)^2 - 1) := by
  unfold dot
  induction k with
  | zero => simp [sum, Semiring.natCast_zero]; grind
  | succ k ih =>
    rw [sum, Semiring.natCast_succ]
    unfold axis at *
    grind

theorem shiftSum (w f : Nat → R) (h k : Nat) :
    dot f (shift w h) (h+k) = dot (fun i => f (h+i)) w k := by
  unfold dot
  induction k with
  | zero =>
    simp only [Nat.add_zero, sum]
    suffices ∀ m ≤ h, sum (fun i => f i * shift w h i) m = 0 from this h (by omega)
    intro m
    induction m with
    | zero => simp [sum]
    | succ m ih =>
      intro hm
      rw [sum, ih (by omega)]
      simp [shift, show m < h by omega, Semiring.mul_zero, Semiring.add_zero]
  | succ k ih =>
    rw [Nat.add_succ, sum, sum, ih]
    simp [shift, show ¬ h+k < h by omega]

theorem truncate (w f : Nat → R) (N k : Nat) (hw : ∀ i ≥ N, w i = 0)
    (hk : k ≥ N) : dot f w k = dot f w N := by
  induction k with
  | zero => simp [show N = 0 by omega]
  | succ k ih =>
    by_cases e : k+1 = N
    · rw [e]
    unfold dot at *
    rw [sum, ih (by omega), hw k (by omega), Semiring.mul_zero, Semiring.add_zero]

theorem proj (w : Nat → R) (N h : Nat) (hw : ∀ i ≥ N, w i = 0)
    (hh : h ≤ 5) : dot (axis (N+5)) (err w h) (N+5) = -2*(h:R)*sum w N := by
  let f := axis (N+5) (R := R)
  have sub (k : Nat) : dot f (err w h) k = dot f w k - dot f (shift w h) k := by
    unfold dot
    induction k with
    | zero => simp [sum]; grind
    | succ k ih => simp only [sum, err] at *; grind
  have sh : dot f (shift w h) (N+5) = dot (fun i => f (h+i)) w N := by
    have e := shiftSum w f h (N+5-h)
    rw [show h+(N+5-h) = N+5 by omega, truncate _ _ N _ hw (by omega)] at e
    exact e
  rw [sub, sh, truncate _ _ N _ hw (by omega)]
  suffices ∀ k, dot f w k - dot (fun i => f (h+i)) w k = -2*(h:R)*sum w k from this N
  intro k
  unfold dot
  induction k with
  | zero => simp [sum]; grind
  | succ k ih =>
    simp only [sum, f, axis, Semiring.natCast_add] at *
    grind

theorem grad (w : Nat → R) (N h : Nat) (hw : ∀ i ≥ N, w i = 0)
    (hh : h ≤ 5) : cost w N h = 2*corr w N 0 - 2*corr w N h := by
  have e := shiftSum w (shift w h) h (N+5-h)
  rw [show h+(N+5-h) = N+5 by omega, truncate _ _ N _ hw (by omega)] at e
  have eq : (fun i => shift w h (h+i)) = w := by funext i; simp [shift, show ¬ h+i < h by omega]
  rw [eq, ← truncate w w N (N+5) hw (by omega)] at e
  have aux (k : Nat) : dot (err w h) (err w h) k =
      dot w w k + dot (shift w h) (shift w h) k - 2*dot w (shift w h) k := by
    unfold dot
    induction k with
    | zero => simp [sum]; grind
    | succ k ih => simp only [sum, err] at *; grind
  unfold cost corr
  rw [aux,e,show shift w 0 = w by funext i; simp [shift]]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem cs (u v : Nat → R) (k : Nat) :
    dot u v k ^ 2 ≤ dot u u k * dot v v k := by
  have pos (a b : R) (j : Nat) :
      0 ≤ a^2 * dot v v j + b^2 * dot u u j - 2*a*b*dot u v j := by
    unfold dot
    induction j with
    | zero => simp [sum]; grind
    | succ j ih =>
      simp only [sum]
      have hp := OrderedRing.sq_nonneg (a := a*v j-b*u j)
      grind
  induction k with
  | zero => simp [dot,sum]; grind
  | succ k ih =>
    have hp := pos (u k) (v k) k
    simp only [dot,sum] at *
    grind

theorem lagBound (w : Nat → R) (N h : Nat) (hw : ∀ i ≥ N, w i = 0)
    (hh : h ≤ 5) (unit : sum w N = 1) :
    12*(h:R)^2 ≤ (((N+5:Nat):R)^3 - ((N+5:Nat):R))*cost w N h := by
  have hc := cs (axis (N+5)) (err w h) (N+5)
  rw [proj w N h hw hh,unit] at hc
  have e := axisSum (R := R) (N+5) (N+5)
  unfold cost
  have he := congrArg (fun x => x * dot (err w h) (err w h) (N+5)) e
  grind

theorem sharpLower (w : Nat → R) (N : Nat) (hw : ∀ i ≥ N, w i = 0)
    (unit : sum w N = 1) :
    840 ≤ (((N+5:Nat):R)^3 - ((N+5:Nat):R))*risk w N := by
  have decomp : risk w N = 9*cost w N 1 + cost w N 2 + 2*cost w N 4 + cost w N 5 := by
    unfold risk
    rw [grad w N 1 hw (by decide),grad w N 2 hw (by decide),
        grad w N 4 hw (by decide),grad w N 5 hw (by decide)]
    grind
  rw [decomp]
  have a := lagBound w N 1 hw (by decide) unit
  have b := lagBound w N 2 hw (by decide) unit
  have c := lagBound w N 4 hw (by decide) unit
  have d := lagBound w N 5 hw (by decide) unit
  grind
#print axioms sharpLower
end Recovery
