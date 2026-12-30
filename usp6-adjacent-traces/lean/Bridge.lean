import Optimal
import Stability
import Rates
namespace Recovery
open Stable
set_option maxHeartbeats 2000000

/- A lag expansion with actual signed-shift moments as coefficients.
   The parameter k is the last included lag. -/
def variance (w : Nat → Int) (N : Nat) (n s : Int) : Nat → Int
| 0 => covariance n 0 * corr w N 0
| k+1 => variance w N n s k + 2 * covariance n (s*(k+1:Int)) * corr w N (k+1)

theorem tail (w : Nat → Int) (N : Nat) (n s : Int) (hn : 9 ≤ n) (hs : 1 ≤ s)
    (k : Nat) (hk : k ≥ 5) : variance w N n s k = variance w N n s 5 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k+1 = 5
    · rw [h]
    have e : 6 ≤ s*(k+1:Int) := by
      have := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ (k+1:Int) by omega)
      rw [Int.one_mul] at this
      omega
    rw [variance,ih (by omega), allLags _ _ hn (by omega)]
    generalize s*((k:Int)+1) = j at *
    simp [kernel,show j ≠ 0 by omega,show j ≠ 1 by omega,show j ≠ 2 by omega,
      show j ≠ 4 by omega,show j ≠ 5 by omega]

theorem link (w : Nat → Int) (N : Nat) (n : Int) (hn : 9 ≤ n) :
    variance w N n 1 (N+5) = risk w N := by
  rw [tail w N n 1 hn (by decide) _ (by omega)]
  simp only [variance, risk,Int.natCast_succ,Int.natCast_zero]
  repeat rw [allLags _ _ hn (by decide)]
  simp [kernel]
  <;> grind

def pad (N : Nat) (w : Nat → Int) (i : Nat) := if i < N then w i else 0
theorem padded (N h : Nat) (f : Nat → Int) (hh : h ≤ 5) :
    corr (pad N f) N h = dot (fun i => f (h+i)) f (N-h) := by
  have t := shiftSum (pad N f) (pad N f) h (N+5-h)
  rw [show h+(N+5-h) = N+5 by omega] at t
  unfold corr
  rw [t]
  have z : ∀ i ≥ N-h, pad N f (h+i) = 0 := by
    intro i hi
    simp [pad, show ¬ h+i<N by omega]
  have cut (k : Nat) (a : N-h ≤ k) :
      dot (fun i => pad N f (h+i)) (pad N f) k =
      dot (fun i => pad N f (h+i)) (pad N f) (N-h) := by
    induction k with
    | zero => rw [show N-h = 0 by omega]
    | succ k ih =>
      by_cases e : k+1 = N-h
      · rw [e]
      unfold dot at *
      simp only [sum,ih (by omega),z k (by omega),Int.zero_mul,Int.add_zero]
  rw [cut _ (by omega)]
  suffices ∀ k ≤ N-h, dot (fun i => pad N f (h+i)) (pad N f) k =
      dot (fun i => f (h+i)) f k from this _ (by omega)
  intro k
  unfold dot
  induction k with
  | zero => simp [sum]
  | succ k ih =>
    intro hk
    simp only [sum,ih (by omega)]
    simp [pad,show h+k<N by omega,show k<N by omega]

def parabola (N i : Nat) := q N (i+1 : Int)
theorem pair (N h : Nat) (hh : h ≤ 5) (hn : 5 ≤ N) :
    30*corr (pad N (parabola N)) N h = A N h := by
  rw [padded _ _ _ hh, ← overlapFormula N h (by omega)]
  suffices ∀ k, dot (fun i => parabola N (h+i)) (parabola N) k = overlap N h k by rw [this]
  intro k
  unfold dot
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [sum,overlap,ih]
    simp only [parabola,Int.natCast_add]
    rw [show (h:Int)+k+1 = (k:Int)+1+h by omega, Int.mul_comm (q N ((k:Int)+1+h))]

theorem upper (N : Nat) (n : Int) (hn : 9 ≤ n) (hN : 5 ≤ N) :
    30 * variance (pad N (parabola N)) N n 1 (N+5) =
    700*((N:Int)+1)^3 - 2460*((N:Int)+1)^2 - 700*((N:Int)+1) + 10380 := by
  rw [link _ _ _ hn, ← tapered]
  have a := pair N 0 (by decide) hN
  have b := pair N 1 (by decide) hN
  have c := pair N 2 (by decide) hN
  have d := pair N 4 (by decide) hN
  have e := pair N 5 (by decide) hN
  unfold risk energy
  grind
theorem flat (N h : Nat) (hh : h ≤ 5) :
    corr (pad N (fun _ => 1)) N h = ((N-h:Nat):Int) := by
  rw [padded _ _ _ hh]
  generalize N-h = k
  unfold dot
  induction k with
  | zero => rfl
  | succ k ih => rw [sum,ih,Int.natCast_succ]; rfl

theorem threeStrides (N : Nat) (n s : Int) (hn : 9 ≤ n) (hs : 6 ≤ s) :
    let w := pad N (fun _ => 1)
    (5 ≤ N → variance w N n 1 (N+5) = 48) ∧
    (2 ≤ N → variance w N n 2 (N+5) = 20*(N:Int)+10) ∧
    variance w N n s (N+5) = 26*(N:Int) := by
  dsimp only
  constructor
  · intro hn'
    rw [link _ _ _ hn]
    unfold risk
    repeat rw [flat _ _ (by decide)]
    omega
  constructor
  · intro hn'
    rw [tail _ _ _ _ hn (by decide) _ (by omega)]
    simp only [variance,Int.natCast_succ,Int.natCast_zero]
    repeat rw [allLags _ _ hn (by decide)]
    repeat rw [flat _ _ (by decide)]
    simp [kernel]
    <;> omega
  · have aux (k : Nat) : variance (pad N (fun _ => 1)) N n s k = 26*(N:Int) := by
      induction k with
      | zero => rw [variance,allLags _ _ hn (by decide),flat _ _ (by decide)]; rfl
      | succ k ih =>
        have big : 6 ≤ s*(k+1:Int) := by
          have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ (k+1:Int) by omega) (show 0 ≤ s by omega)
          rw [Int.mul_one] at this
          omega
        rw [variance,ih,allLags _ _ hn (by omega)]
        generalize s*((k:Int)+1) = j at *
        simp [kernel,show j ≠ 0 by omega,show j ≠ 1 by omega,show j ≠ 2 by omega,
          show j ≠ 4 by omega,show j ≠ 5 by omega]
    exact aux _

theorem weightSum (N : Nat) : 6 * sum (pad N (parabola N)) N =
    (N:Int)*(N+1)*(N+2) := by
  have a (k : Nat) (hk : k ≤ N) : sum (pad N (parabola N)) k = mass N k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [sum,mass,ih (by omega)]
      simp [pad,parabola,show k<N by omega]
  rw [a N (by omega),massSum]
  grind
#print axioms upper
#print axioms threeStrides
#print axioms weightSum

/- Division-free finite upper bound for the normalized estimator. -/
theorem finiteUpper (N : Nat) (n : Int) (hn : 9 ≤ n) (hN : 5 ≤ N) :
    let w := pad N (parabola N)
    (N:Int)^3 * variance w N n 1 (N+5) ≤ 840 * (sum w N)^2 := by
  dsimp only
  have E := upper N n hn hN
  have S := weightSum N
  let x := (N:Int)
  have p : 0 ≤ x := Int.natCast_nonneg _
  have p2 := Int.mul_nonneg p p
  have p3 := Int.mul_nonneg p2 p
  have p4 := Int.mul_nonneg p3 p
  have p5 := Int.mul_nonneg p4 p
  have cert : 0 ≤ 4560*x^5+12620*x^4+480*x^3+2800*x^2 := by grind
  have identity :
      30 * (840 * (sum (pad N (parabola N)) N)^2 -
        x^3 * variance (pad N (parabola N)) N n 1 (N+5)) =
      4560*x^5+12620*x^4+480*x^3+2800*x^2 := by
    have H := congrArg (fun z : Int => z^2) S
    have J := congrArg (fun z : Int => z*x^3) E
    dsimp [x] at *
    grind
  change x^3 * _ ≤ _
  omega
#print axioms finiteUpper
end Recovery
