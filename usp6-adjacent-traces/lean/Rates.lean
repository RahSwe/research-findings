import Std
/- The rates use the lag coefficients established separately in Moments.lean.
   All sums use integral, unnormalized weights. -/
def q (n i : Int) := i * (n+1-i)
def overlap (n h : Int) : Nat → Int
  | 0 => 0
  | k+1 => overlap n h k + q n (k+1 : Int) * q n (k+1+h : Int)
def primitive (n h k : Int) :=
  let b := n+1
  let c := h*(b-h)
  6*k^5+15*k^4+10*k^3-k -
  15*(b-h)*k^2*(k+1)^2 +
  5*(b*(b-2*h)-c)*k*(k+1)*(2*k+1) +
  15*b*c*k*(k+1)
set_option maxHeartbeats 4000000
theorem sumPoly (n h : Int) (k : Nat) :
    30 * overlap n h k = primitive n h k := by
  induction k with
  | zero => simp [overlap, primitive]
  | succ k ih =>
    rw [overlap, Int.mul_add, ih]
    simp only [Int.natCast_succ, primitive, q]
    grind
def A (n h : Int) :=
  let m := n-h
  m*(m+1)*(m+2)*((m+1)^2+1+5*h*(n+1))
theorem overlapFormula (n h : Nat) (le : h ≤ n) :
    30 * overlap n h (n-h) = A n h := by
  rw [sumPoly, Int.ofNat_sub le]
  unfold primitive A
  grind
def energy (a : Int → Int) := 26*a 0 - 18*a 1 - 2*a 2 - 4*a 4 - 2*a 5
theorem uniform (n : Int) : energy (fun h => n-h) = 48 := by
  unfold energy
  grind
theorem tapered (n : Int) :
    energy (A n) = 700*(n+1)^3 - 2460*(n+1)^2 - 700*(n+1) + 10380 := by
  unfold energy A
  grind
def mass (n : Int) : Nat → Int
  | 0 => 0
  | k+1 => mass n k + q n (k+1 : Int)
theorem massSum (n : Int) (k : Nat) :
    6 * mass n k = (k:Int)*(k+1)*(3*n+2-2*k) := by
  induction k with
  | zero => simp [mass]
  | succ k ih =>
    rw [mass, Int.mul_add, ih]
    simp only [Int.natCast_succ, q]
    grind
#print axioms overlapFormula
#print axioms uniform
#print axioms tapered
#print axioms massSum
