import Std
namespace Scheduling
def a : List Nat := [1,2,6,11,19,24,28,41]
def b : List Nat := [1,3,4,14,16,26,27,41]
def summary (xs : List Nat) :=
  (xs.length, xs.min?, xs.max?, (List.range 5).map fun i => (xs.map (· ^ (i+1))).sum)
def sums : List Nat → List Nat
  | [] => [0]
  | x :: xs => let ys := sums xs; ys ++ ys.map (· + x)
def optimum (xs : List Nat) :=
  ((sums xs).map fun t => max t (xs.sum - t)).min?
set_option maxHeartbeats 6000000
theorem separation : summary a = summary b ∧ optimum a = some 66 ∧ optimum b = some 67 := by
  decide +kernel
#print axioms separation
end Scheduling
