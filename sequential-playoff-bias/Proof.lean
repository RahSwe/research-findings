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
def mx (x : V) := x.foldl max 0
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def triples (v : V) := (pairs v).flatMap fun (i,j) => (v.filter (· > j)).map fun k => (i,j,k)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def perms : Nat → V → List V
  | 0, _ => [[]]
  | n+1, v => v.flatMap fun i => (perms n (v.erase i)).map (i :: ·)
def beat (x : V) (i j : Nat) := (atN x i).testBit j
def score (x : V) := sorted (x.map fun m => count (fun i => m.testBit i) (idx x))
def participation (x : V) :=
  let cyc := (triples (idx x)).filter fun (i,j,k) =>
    (beat x i j == beat x j k) && (beat x j k == beat x k i)
  sorted ((idx x).map fun a => (cyc.filter fun (i,j,k) => [i,j,k].contains a).length)
def two (x : V) (i j : Nat) := (idx x).any fun k => beat x i k && beat x k j
def kings (x : V) := count (fun i => (idx x).all fun j => i == j || beat x i j || two x i j) (idx x)
def agenda (x : V) :=
  let wins := (perms x.length (idx x)).map fun p =>
    p.tail.foldl (fun i j => if beat x i j then i else j) (p.headD 0)
  mx ((idx x).map fun i => wins.count i)
def sampleA : V := [2, 12, 17, 37, 11, 23]
def sampleB : V := [16, 33, 3, 7, 14, 29]
theorem separation :
    score sampleA = score sampleB ∧
    participation sampleA = participation sampleB ∧
    kings sampleA = kings sampleB ∧
    agenda sampleA = 262 ∧
    agenda sampleB = 310 := by decide +kernel
#print axioms separation
end Witness
