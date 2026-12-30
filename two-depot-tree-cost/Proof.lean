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
def ancestors (x : V) : Nat → Nat → V
  | 0,_ => []
  | n+1,i => if i == 0 then [0] else i :: ancestors x n (atN x i)
def paths (x : V) := (idx x).map (ancestors x x.length)
def degree (x : V) (i : Nat) := (x.tail.count i) + if i == 0 then 0 else 1
def deg (x : V) := sorted ((idx x).map (degree x))
def matrix (x : V) :=
  let p := paths x
  p.map fun u => p.map fun v =>
    (u.filter fun i => !(v.contains i)).length + (v.filter fun i => !(u.contains i)).length
def hist (x iset : V) :=
  let d := matrix x
  sorted ((pairs iset).map fun (i,j) => atN (d[i]?.getD []) j)
def dist (x : V) := hist x (idx x)
def pair (x : V) :=
  let d := matrix x
  mn ((pairs (idx x)).map fun (i,j) => (List.zipWith min (d[i]?.getD []) (d[j]?.getD [])).sum)
def sampleA : V := [0, 0, 1, 2, 3, 4, 4, 2, 7, 2]
def sampleB : V := [0, 0, 1, 2, 3, 4, 4, 4, 3, 8]
theorem separation :
    deg sampleA = deg sampleB ∧
    dist sampleA = dist sampleB ∧
    pair sampleA = 10 ∧
    pair sampleB = 11 := by decide +kernel
#print axioms separation
end Witness
