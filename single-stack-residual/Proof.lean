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
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def triples (v : V) := (pairs v).flatMap fun (i,j) => (v.filter (· > j)).map fun k => (i,j,k)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def inv (x : V) := ((pairs (idx x)).filter fun (i,j) => atN x i > atN x j).length
def tri (x : V) := sorted ((triples (idx x)).map fun (i,j,k) =>
  let t := [atN x i,atN x j,atN x k]
  code (t.map fun v => count (fun u => decide (u < v)) t))
def jump (x : V) := sorted ((x.zip x.tail).map fun (a,b) => diff a b)
def stackCost (x : V) :=
  let z := x.foldl (fun (s,out) v =>
    (v :: s.dropWhile (· < v),out ++ s.takeWhile (· < v))) (([] : V),([] : V))
  inv (z.2 ++ z.1)
def sampleA : V := [1, 4, 2, 0, 3]
def sampleB : V := [3, 0, 2, 4, 1]
theorem separation :
    tri sampleA = tri sampleB ∧
    jump sampleA = jump sampleB ∧
    stackCost sampleA = 1 ∧
    stackCost sampleB = 2 := by decide +kernel
#print axioms separation
end Witness
