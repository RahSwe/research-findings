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
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def ancestors (x : V) : Nat → Nat → V
  | 0,_ => []
  | n+1,i => if i == 0 then [0] else i :: ancestors x n (atN x i)
def paths (x : V) := (idx x).map (ancestors x x.length)
def degree (x : V) (i : Nat) := (x.tail.count i) + if i == 0 then 0 else 1
def deg (x : V) := sorted ((idx x).map (degree x))
def cuts (x : V) := sorted ((idx x).tail.map fun i =>
  let s := ((paths x).filter fun p => p.contains i).length
  min s (x.length-s))
def hubs (x : V) := count (fun i => degree x i ≥ 3 && degree x (atN x i) ≥ 3) (idx x).tail
def sampleA : V := [0, 0, 1, 2, 3, 4, 4, 2, 2]
def sampleB : V := [0, 0, 1, 2, 3, 4, 4, 4, 3]
theorem separation :
    deg sampleA = deg sampleB ∧
    cuts sampleA = cuts sampleB ∧
    hubs sampleA = 0 ∧
    hubs sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
