import Std
namespace Resilience
-- Adjacency masks, vertex 4*r+c. The low bit refers to vertex zero.
def rook := [4382,8749,17483,34951,4577,8914,17588,34936,7697,11554,19268,34696,57617,53794,46148,30856]
def shr := [36922,12389,24778,49301,937,1619,3238,2396,14992,25904,51808,38336,43267,21254,42508,23561]
def linked (g : List Nat) (a b c d : Nat) : Bool :=
  let v := (1 <<< a) ||| (1 <<< b) ||| (1 <<< c) ||| (1 <<< d)
  let step := fun (x : Nat) => x |||
    (if x.testBit b then g.getD b 0 else 0) |||
    (if x.testBit c then g.getD c 0 else 0) |||
    (if x.testBit d then g.getD d 0 else 0)
  let first := (1 <<< a) ||| g.getD a 0
  step (step first) &&& v == v
def rows := List.range 4
def pairs := rows.flatMap fun i => (rows.filter (i < ·)).map fun j => (i,j)
def spread (g : List Nat) :=
  (rows.map fun i => (rows.map fun j => (rows.map fun k =>
    (rows.filter fun l => linked g i (4+j) (8+k) (12+l)).length).sum).sum).sum
def clustered (g : List Nat) :=
  (pairs.map fun (r,s) => (pairs.map fun (a,b) =>
    (pairs.filter fun (c,d) => linked g (4*r+a) (4*r+b) (4*s+c) (4*s+d)).length).sum).sum
def regular (g : List Nat) :=
  (List.range 16).all fun i => (List.range 16).all fun j =>
    let x := g.getD i 0
    let y := g.getD j 0
    !x.testBit i && (x.testBit j == y.testBit i) &&
    (((List.range 16).filter (x &&& y).testBit).length == if i == j then 6 else 2)
set_option maxHeartbeats 6000000
theorem spectra : regular rook && regular shr := by decide +kernel
theorem reversal : spread rook = 4 ∧ spread shr = 104 ∧
    clustered rook = 180 ∧ clustered shr = 96 := by decide +kernel
-- Mixture uses a/b probability of the spread experiment, b positive.
theorem threshold (a b : Int) :
    100 * 216 * a - 84 * 256 * (b-a) = 96 * (449*a - 224*b) := by grind
#print axioms spectra
#print axioms reversal
#print axioms threshold
end Resilience
