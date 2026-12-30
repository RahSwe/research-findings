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
def perms : Nat → V → List V
  | 0, _ => [[]]
  | n+1, v => v.flatMap fun i => (perms n (v.erase i)).map (i :: ·)
def colsOf (x : V) := (List.range 4).map fun j =>
  ((idx x).map fun i => if (atN x i).testBit j then 2^i else 0).sum
def bits (z : Nat) := count (fun i => z.testBit i) (List.range 16)
def sizes (x : V) := sorted (x.map bits)
def overlap (x : V) := sorted ((pairs (idx x)).map fun (i,j) => bits (atN x i &&& atN x j))
def rows := sizes
def cols (x : V) := sizes (colsOf x)
def rp := overlap
def assignments (x : V) := ((perms 4 (idx x)).filter fun p =>
  (idx p).all fun j => (atN x (atN p j)).testBit j).length
def sampleA : V := [1, 2, 3, 12]
def sampleB : V := [4, 6, 8, 9]
theorem separation :
    rows sampleA = rows sampleB ∧
    cols sampleA = cols sampleB ∧
    rp sampleA = rp sampleB ∧
    assignments sampleA = 0 ∧
    assignments sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
