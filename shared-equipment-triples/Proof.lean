import Std
namespace Witness
set_option maxHeartbeats 32000000
set_option maxRecDepth 8000
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def triples (v : V) := (pairs v).flatMap fun (i,j) => (v.filter (· > j)).map fun k => (i,j,k)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def colsOf (x : V) := (List.range 4).map fun j =>
  ((idx x).map fun i => if (atN x i).testBit j then 2^i else 0).sum
def bits (z : Nat) := count (fun i => z.testBit i) (List.range 16)
def sizes (x : V) := sorted (x.map bits)
def overlap (x : V) := sorted ((pairs (idx x)).map fun (i,j) => bits (atN x i &&& atN x j))
def rows := sizes
def cols (x : V) := sizes (colsOf x)
def rp := overlap
def common (x : V) := ((triples x).filter fun (i,j,k) => bits (i &&& j &&& k) ≥ 2).length
def sampleA : V := [3, 7, 12, 13]
def sampleB : V := [6, 9, 11, 13]
theorem separation :
    rows sampleA = rows sampleB ∧
    cols sampleA = cols sampleB ∧
    rp sampleA = rp sampleB ∧
    common sampleA = 0 ∧
    common sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
