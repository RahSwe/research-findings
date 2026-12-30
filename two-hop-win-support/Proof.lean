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
def beat (x : V) (i j : Nat) := (atN x i).testBit j
def score (x : V) := sorted (x.map fun m => count (fun i => m.testBit i) (idx x))
def participation (x : V) :=
  let cyc := (triples (idx x)).filter fun (i,j,k) =>
    (beat x i j == beat x j k) && (beat x j k == beat x k i)
  sorted ((idx x).map fun a => (cyc.filter fun (i,j,k) => [i,j,k].contains a).length)
def two (x : V) (i j : Nat) := (idx x).any fun k => beat x i k && beat x k j
def links (x : V) := ((idx x).map fun i => count (fun j => beat x i j && two x i j) (idx x)).sum
def sampleA : V := [10, 20, 33, 22, 37, 11]
def sampleB : V := [36, 17, 10, 35, 13, 22]
theorem separation :
    score sampleA = score sampleB ∧
    participation sampleA = participation sampleB ∧
    links sampleA = 9 ∧
    links sampleB = 12 := by decide +kernel
#print axioms separation
end Witness
