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
def mn (x : V) := x.foldl min (x.headD 0)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def triples (v : V) := (pairs v).flatMap fun (i,j) => (v.filter (· > j)).map fun k => (i,j,k)
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def dis (x : V) := sorted ((idx x).map fun i => diff i (atN x i))
def tri (x : V) := sorted ((triples (idx x)).map fun (i,j,k) =>
  let t := [atN x i,atN x j,atN x k]
  code (t.map fun v => count (fun u => decide (u < v)) t))
def orbit (x : V) : Nat → Nat → V
  | 0,_ => []
  | k+1,i => i :: orbit x k (atN x i)
def swaps (x : V) := count (fun i => mn (orbit x x.length i) != i) (idx x)
def sampleA : V := [2, 5, 0, 4, 6, 1, 3]
def sampleB : V := [2, 3, 6, 0, 5, 1, 4]
theorem separation :
    tri sampleA = tri sampleB ∧
    dis sampleA = dis sampleB ∧
    swaps sampleA = 4 ∧
    swaps sampleB = 6 := by decide +kernel
#print axioms separation
end Witness
