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
def mn (x : V) := x.foldl min (x.headD 0)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def perms : Nat → V → List V
  | 0, _ => [[]]
  | n+1, v => v.flatMap fun i => (perms n (v.erase i)).map (i :: ·)
def beat (x : V) (i j : Nat) := (atN x i).testBit j
def score (x : V) := sorted (x.map fun m => count (fun i => m.testBit i) (idx x))
def overlaps (x : V) := sorted ((pairs (idx x)).map fun (i,j) =>
  count (fun k => beat x i k && beat x j k) (idx x))
def feedback (x : V) := mn ((perms x.length (idx x)).map fun p =>
  ((pairs (idx p)).filter fun (i,j) => beat x (atN p j) (atN p i)).length)
def sampleA : V := [6, 12, 24, 49, 35, 7]
def sampleB : V := [36, 17, 10, 19, 37, 14]
theorem separation :
    score sampleA = score sampleB ∧
    overlaps sampleA = overlaps sampleB ∧
    feedback sampleA = 3 ∧
    feedback sampleB = 4 := by decide +kernel
#print axioms separation
end Witness
