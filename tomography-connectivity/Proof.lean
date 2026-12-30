import Std
namespace Tomography
def a : List (Nat × Nat) := [(0, 2), (1, 2), (1, 14), (2, 2), (2, 8), (2, 14), (3, 2), (3, 8), (3, 14), (3, 16), (3, 20), (4, 2), (4, 8), (5, 2), (5, 16), (6, 2), (6, 6), (6, 22), (7, 2), (7, 6), (7, 14), (7, 22), (8, 2), (8, 22), (9, 0), (9, 1), (9, 2), (9, 4), (10, 0), (10, 4), (10, 12), (10, 20), (10, 24), (11, 0), (11, 1), (11, 2), (11, 4), (11, 20), (12, 2), (12, 10), (13, 2), (13, 18), (14, 2), (14, 6), (14, 10), (14, 12), (14, 18), (15, 2), (15, 12), (15, 18), (16, 2), (16, 12), (17, 2)]
def b : List (Nat × Nat) := [(0, 2), (1, 2), (1, 12), (2, 2), (2, 12), (2, 18), (3, 2), (3, 6), (3, 10), (3, 12), (3, 18), (4, 2), (4, 18), (5, 2), (5, 10), (6, 2), (6, 4), (6, 20), (7, 4), (7, 12), (7, 20), (7, 24), (8, 2), (8, 4), (9, 0), (9, 1), (9, 2), (9, 22), (10, 0), (10, 2), (10, 6), (10, 14), (10, 22), (11, 0), (11, 1), (11, 2), (11, 6), (11, 22), (12, 2), (12, 16), (13, 2), (13, 8), (14, 2), (14, 8), (14, 14), (14, 16), (14, 20), (15, 2), (15, 8), (15, 14), (16, 2), (16, 14), (17, 2)]
def dirs : List (Int × Int) := [(1,0),(0,1),(1,2),(-1,2),(1,4),(-1,4),(1,1),(-1,1)]
-- Six-bit bins, at most 53 points. Every shifted index is nonnegative.
def profile (s : List (Nat × Nat)) (d : Int × Int) :=
  (s.map fun (x,y) => 64 ^ (32 + d.2 * (x:Int) - d.1 * (y:Int)).toNat).sum
-- Row pitch 20 gives two blank guard columns between consecutive rows.
def board (s : List (Nat × Nat)) : Nat := (s.map fun (x,y) => 1 <<< (20*y+x)).sum
def left : Nat := ((List.range 25).map fun y => 1 <<< (20*y)).sum
def step (s v : Nat) :=
  s &&& (v ||| (v <<< 1) ||| (v >>> 1) ||| (v <<< 20) ||| (v >>> 20))
def reach (s : Nat) : Nat → Nat
| 0 => s &&& left
| n+1 => step s (reach s n)
def exposed (s : Nat) (i : Nat) :=
  if s.testBit i then
    4 - (([i,i+19,i+21,i+40].filter fun j => (s <<< 20).testBit j).length)
  else 0
def perimeter (s : Nat) := ((List.range 500).map (exposed s)).sum
set_option maxHeartbeats 6000000
theorem projections : dirs.map (profile a) = dirs.map (profile b) := by decide +kernel
theorem boundary : perimeter (board a) = 142 ∧ perimeter (board b) = 142 := by decide +kernel
theorem crossing :
    (reach (board a) 21 &&& (left <<< 17)) ≠ 0 ∧
    (reach (board b) 21 &&& (left <<< 17)) = 0 ∧
    reach (board b) 22 = reach (board b) 21 := by decide +kernel
#print axioms projections
#print axioms boundary
#print axioms crossing
end Tomography

namespace Tomography
theorem staysBlocked (k : Nat) :
    reach (board b) (21+k) &&& (left <<< 17) = 0 := by
  have stable (n : Nat) : reach (board b) (21+n) = reach (board b) 21 := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Nat.add_succ, reach, ih]
      exact crossing.2.2
  rw [stable k]
  exact crossing.2.1
#print axioms staysBlocked
end Tomography
