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
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def ends := firstLast
def desc (x : V) := (idx x).filter fun i => i+1 < x.length && atN x i > atN x (i+1)
def dis (x : V) := sorted ((idx x).map fun i => diff i (atN x i))
def inv (x : V) := ((pairs (idx x)).filter fun (i,j) => atN x i > atN x j).length
def wait (x : V) := ((idx x).map fun i => mx (x.take (i+1))-i).sum
def sampleA : V := [1, 3, 2, 5, 0, 4]
def sampleB : V := [1, 5, 0, 3, 2, 4]
theorem separation :
    inv sampleA = inv sampleB ∧
    dis sampleA = dis sampleB ∧
    desc sampleA = desc sampleB ∧
    ends sampleA = ends sampleB ∧
    wait sampleA = 7 ∧
    wait sampleB = 11 := by decide +kernel
#print axioms separation
end Witness
