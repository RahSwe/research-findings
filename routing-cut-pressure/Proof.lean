import Std
namespace Witness
set_option maxHeartbeats 32000000
set_option maxRecDepth 8000
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def diff (a b : Nat) := (a-b)+(b-a)
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def mx (x : V) := x.foldl max 0
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def ends := firstLast
def inv (x : V) := ((pairs (idx x)).filter fun (i,j) => atN x i > atN x j).length
def jump (x : V) := sorted ((x.zip x.tail).map fun (a,b) => diff a b)
def crossing (x : V) := mx ((idx x).map fun i => count (fun v => decide (v > i)) (x.take (i+1)))
def sampleA : V := [1, 4, 2, 3, 5, 0]
def sampleB : V := [1, 3, 4, 2, 5, 0]
theorem separation :
    inv sampleA = inv sampleB ∧
    jump sampleA = jump sampleB ∧
    ends sampleA = ends sampleB ∧
    crossing sampleA = 1 ∧
    crossing sampleB = 2 := by decide +kernel
#print axioms separation
end Witness
