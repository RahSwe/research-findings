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
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def ends := firstLast
def tri (x : V) := sorted ((triples (idx x)).map fun (i,j,k) =>
  let t := [atN x i,atN x j,atN x k]
  code (t.map fun v => count (fun u => decide (u < v)) t))
def records (x : V) := count (fun i => mx (x.take (i+1)) == atN x i) (idx x)
def sampleA : V := [0, 6, 3, 5, 4, 1, 2]
def sampleB : V := [0, 5, 6, 4, 1, 3, 2]
theorem separation :
    tri sampleA = tri sampleB ∧
    ends sampleA = ends sampleB ∧
    records sampleA = 2 ∧
    records sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
