import Moments
namespace Stable
structure Lin where
  a : Int
  b : Int
  c : Int
def val (n h : Int) (x : Lin) := x.a*n + x.b*h + x.c
def plus (x y : Lin) : Lin := ⟨x.a+y.a,x.b+y.b,x.c+y.c⟩
def minus (x y : Lin) : Lin := ⟨x.a-y.a,x.b-y.b,x.c-y.c⟩
def far (x : Lin) : Bool :=
 (x.a ≥ 1 && x.b ≥ 0 && x.c ≥ -5) || (x.a ≤ -1 && x.b ≤ 0 && x.c ≤ 5)
def edge (x : Lin) : Bool :=
 (x.b ≥ 1 && x.c ≥ -4) || (x.b ≤ -1 && x.c ≤ 4)
def ok (x y z : Lin) : Bool :=
 far x || far y || far z ||
 (x.a == 0 && y.a == 0 && z.a == 0 &&
 ((x.b == 0 && y.b == 0 && z.b == 0) || edge x || edge y || edge z))
def cert : List Lin → Lin → Lin → Lin → Bool
| [],x,y,z => ok x y z
| t::ts,x,y,z =>
  cert ts (plus x t) y z && cert ts (minus x t) y z &&
  cert ts x (plus y t) z && cert ts x (minus y t) z &&
  cert ts x y (plus z t) && cert ts x y (minus z t)

theorem big (n h : Int) (hn : n ≥ 9) (hh : h ≥ 0) (x : Lin)
    (hx : far x) : (val n h x).natAbs > 3 := by
  simp [far] at hx
  unfold val
  rcases hx with ⟨⟨a,b⟩,c⟩ | ⟨⟨a,b⟩,c⟩
  · have := Int.mul_le_mul_of_nonneg_right a (show 0 ≤ n by omega)
    have := Int.mul_nonneg b hh
    simp only [Int.one_mul] at *
    omega
  · have := Int.mul_le_mul_of_nonneg_right a (show 0 ≤ n by omega)
    have := Int.mul_le_mul_of_nonneg_right b hh
    simp only [Int.neg_mul, Int.one_mul, Int.zero_mul] at *
    omega
theorem large (h : Int) (hh : h ≥ 8) (x : Lin)
    (hx : edge x) : (x.b*h+x.c).natAbs > 3 := by
  simp [edge] at hx
  rcases hx with ⟨b,c⟩ | ⟨b,c⟩
  · have := Int.mul_le_mul_of_nonneg_right b (show 0 ≤ h by omega)
    simp only [Int.one_mul] at *
    omega
  · have := Int.mul_le_mul_of_nonneg_right b (show 0 ≤ h by omega)
    simp only [Int.neg_mul, Int.one_mul] at *
    omega
def l : Lin := ⟨1,0,0⟩
def r : Lin := ⟨1,0,1⟩
def u : Lin := ⟨1,1,0⟩
def v : Lin := ⟨1,1,1⟩
def one : Lin := ⟨0,0,1⟩
def valid (ts : List Lin) := cert ts one ⟨0,0,2⟩ ⟨0,0,3⟩
set_option maxHeartbeats 8000000
theorem finite : valid [l,r,u,v] = true := by decide +kernel
theorem leaf (x y z : Lin) (n h : Int) (hn : n ≥ 9) (hh : h ≥ 0)
    (e : ok x y z) :
    det (val n h x) (val n h y) (val n h z) =
    det (val 9 (min h 8) x) (val 9 (min h 8) y) (val 9 (min h 8) z) := by
  simp only [ok,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at e
  have b := big n h hn hh
  have d := big 9 (min h 8) (by omega) (by omega)
  rcases e with ((p|p)|p)|⟨⟨⟨a,b'⟩,c⟩,q⟩
  · simp [det,b x p,d x p]
  · simp [det,b y p,d y p]
  · simp [det,b z p,d z p]
  · simp only [val,a,b',c,Int.zero_mul,Int.zero_add]
    by_cases small : h ≤ 8
    · rw [show min h 8 = h by omega]
    rw [show min h 8 = 8 by omega]
    have f := large h (by omega)
    have g := large 8 (by omega)
    rcases q with ((⟨⟨i,j⟩,k⟩|p)|p)|p
    · simp [i,j,k]
    · simp [det,f x p,g x p]
    · simp [det,f y p,g y p]
    · simp [det,f z p,g z p]

@[simp] theorem vp (n h : Int) (x y : Lin) :
    val n h (plus x y) = val n h x + val n h y := by unfold val plus; grind
@[simp] theorem vm (n h : Int) (x y : Lin) :
    val n h (minus x y) = val n h x - val n h y := by unfold val minus; grind

theorem sound (ts : List Lin) (n h : Int) (hn : n ≥ 9) (hh : h ≥ 0)
    (x y z : Lin) (e : cert ts x y z) :
    walk (ts.map (val n h)) (val n h x) (val n h y) (val n h z) =
    walk (ts.map (val 9 (min h 8))) (val 9 (min h 8) x) (val 9 (min h 8) y) (val 9 (min h 8) z) := by
  induction ts generalizing x y z with
  | nil => exact leaf x y z n h hn hh e
  | cons t ts ih =>
    simp only [cert,Bool.and_eq_true] at e
    obtain ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,f⟩,g⟩ := e
    simp only [List.map_cons,walk]
    have A := ih _ _ _ a
    have B := ih _ _ _ b
    have C := ih _ _ _ c
    have D := ih _ _ _ d
    have F := ih _ _ _ f
    have G := ih _ _ _ g
    simp only [vp,vm] at A B C D F G
    rw [A,B,C,D,F,G]

theorem reduce (ts : List Lin) (n h : Int) (hn : n ≥ 9) (hh : h ≥ 0)
    (e : valid ts) : M (ts.map (val n h)) = M (ts.map (val 9 (min h 8))) := by
  simpa [M,val,one] using sound ts n h hn hh one ⟨0,0,2⟩ ⟨0,0,3⟩ e

theorem dependence (n : Int) (hn : 9 ≤ n) :
    M [1] = 0 ∧ M [n] = 0 ∧ M [n+1] = 0 ∧ M [n,1] = 0 ∧
    M [n+1,1] = 0 ∧ M [n,n+1] = 0 ∧ M [n,n+1,1] = 1 := by
  have a := reduce [l] n 0 hn (by decide) (by decide +kernel)
  have b := reduce [r] n 0 hn (by decide) (by decide +kernel)
  have c := reduce [l,one] n 0 hn (by decide) (by decide +kernel)
  have d := reduce [r,one] n 0 hn (by decide) (by decide +kernel)
  have e := reduce [l,r] n 0 hn (by decide) (by decide +kernel)
  have f := reduce [l,r,one] n 0 hn (by decide) (by decide +kernel)
  simp [val,one,l,r] at a b c d e f
  rw [a,b,c,d,e,f]
  decide +kernel

def covariance (n h : Int) :=
  M [n,n+1,n+h,n+1+h] - M [n,n+1,1] - M [n+h,n+h+1,1] + M [1,1]
def kernel (h : Int) : Int :=
  if h = 0 then 26 else if h = 1 then -9 else if h = 2 then -1 else
  if h = 4 then -2 else if h = 5 then -1 else 0
theorem entry (h : Int) (lo : 0 ≤ h) (hi : h ≤ 8) : noise h = kernel h := by
  have cases : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 := by omega
  have t := congrArg (fun xs => xs[h.toNat]?) table
  rcases cases with a|a|a|a|a|a|a|a|a <;> subst h <;>
    exact Option.some.inj t

theorem allLags (n h : Int) (hn : 9 ≤ n) (hh : 0 ≤ h) :
    covariance n h = kernel h := by
  have a := reduce [l,r,u,v] n h hn hh finite
  simp [val,l,r,u,v] at a
  have b := entry (min h 8) (by omega) (by omega)
  have t (k : Int) (hk : k ≥ 9) := (dependence k hk).2.2.2.2.2.2
  have eq : kernel (min h 8) = kernel h := by
    by_cases small : h ≤ 8
    · rw [show min h 8 = h by omega]
    simp [kernel,show min h 8 = 8 by omega,show h ≠ 0 by omega,show h ≠ 1 by omega,show h ≠ 2 by omega,show h ≠ 4 by omega,show h ≠ 5 by omega]
  unfold noise at b
  rw [eq, base.2.2.2.2, show 10+min h 8 = 9+min h 8+1 by omega, t (9+min h 8) (by omega)] at b
  unfold covariance
  rw [t n hn, t (n+h) (by omega)]
  rw [show n+1+h = n+h+1 by omega, a]
  exact b
#print axioms dependence
#print axioms allLags
end Stable
