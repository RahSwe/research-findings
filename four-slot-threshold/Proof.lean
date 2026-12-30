import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def ends := firstLast
def hist (k : Nat) (x : V) :=
  sorted ((List.range (x.length+1-k)).map fun i => code ((x.drop i).take k))
def blocks := hist 3
def area (x : V) := ((idx x).map fun i => i*atN x i).sum
def hot (x : V) := count (fun i => decide (((x.drop i).take 4).sum ≥ 5)) (List.range (x.length-3))
def sampleA : V := [0, 1, 2, 0, 1, 1, 2]
def sampleB : V := [0, 1, 1, 2, 0, 1, 2]
theorem separation :
    ends sampleA = ends sampleB ∧
    blocks sampleA = blocks sampleB ∧
    area sampleA = area sampleB ∧
    hot sampleA = 0 ∧
    hot sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
