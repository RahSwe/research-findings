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
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def desc (x : V) := (idx x).filter fun i => i+1 < x.length && atN x i > atN x (i+1)
def tri (x : V) := sorted ((triples (idx x)).map fun (i,j,k) =>
  let t := [atN x i,atN x j,atN x k]
  code (t.map fun v => count (fun u => decide (u < v)) t))
def lis (x : V) := mx ((List.range (2^x.length)).map fun s =>
  let u := ((idx x).filter (fun i => s.testBit i)).map (atN x)
  if (u.zip u.tail).all (fun (i,j) => decide (i < j)) then u.length else 0)
def sampleA : V := [2, 5, 0, 4, 3, 6, 1]
def sampleB : V := [1, 5, 3, 4, 0, 6, 2]
theorem separation :
    tri sampleA = tri sampleB ∧
    desc sampleA = desc sampleB ∧
    lis sampleA = 3 ∧
    lis sampleB = 4 := by decide +kernel
#print axioms separation
end Witness
