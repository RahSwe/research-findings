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
def two (x : V) (i j : Nat) := (idx x).any fun k => beat x i k && beat x k j
def kings (x : V) := count (fun i => (idx x).all fun j => i == j || beat x i j || two x i j) (idx x)
def strong (x : V) := ((triples (idx x)).map fun (i,j,k) =>
  count (fun l => let s := [i,j,k,l]
                  l > k && sorted (s.map fun a => count (beat x a) s) == [1,1,2,2]) (idx x)).sum
def sampleA : V := [2, 4, 9, 19, 7]
def sampleB : V := [16, 1, 3, 7, 14]
theorem separation :
    score sampleA = score sampleB ∧
    kings sampleA = kings sampleB ∧
    strong sampleA = 2 ∧
    strong sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
