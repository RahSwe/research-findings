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
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def colsOf (x : V) := (List.range 5).map fun j =>
  ((idx x).map fun i => if (atN x i).testBit j then 2^i else 0).sum
def bits (z : Nat) := count (fun i => z.testBit i) (List.range 16)
def sizes (x : V) := sorted (x.map bits)
def overlap (x : V) := sorted ((pairs (idx x)).map fun (i,j) => bits (atN x i &&& atN x j))
def rows := sizes
def cols (x : V) := sizes (colsOf x)
def rp := overlap
def cp (x : V) := overlap (colsOf x)
def deg (x : V) := sorted (x.map fun i => count (fun j => (i &&& j) != 0) x - 1)
def maximal (x : V) := count (fun i => x.all fun j => i == j || (i &&& j) != i) x
def sampleA : V := [3, 7, 25]
def sampleB : V := [21, 22, 24]
theorem separation :
    rows sampleA = rows sampleB ∧
    cols sampleA = cols sampleB ∧
    cp sampleA = cp sampleB ∧
    deg sampleA = deg sampleB ∧
    rp sampleA = rp sampleB ∧
    maximal sampleA = 2 ∧
    maximal sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
