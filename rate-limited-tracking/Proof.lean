import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def diff (a b : Nat) := (a-b)+(b-a)
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def ends := firstLast
def hist (k : Nat) (x : V) :=
  sorted ((List.range (x.length+1-k)).map fun i => code ((x.drop i).take k))
def blocks := hist 3
def area (x : V) := ((idx x).map fun i => i*atN x i).sum
def cost (step : Nat → Nat → Nat × Nat) (x : V) :=
  (x.foldl (fun (s,c) v => let t := step s v; (t.1,c+t.2)) (0,0)).2
def ramp := cost fun s v => let z := max (s-1) (min (s+1) v); (z,diff z v)
def sampleA : V := [2, 0, 1, 2, 0, 2, 1, 0, 1]
def sampleB : V := [2, 0, 2, 1, 0, 1, 2, 0, 1]
theorem separation :
    ends sampleA = ends sampleB ∧
    blocks sampleA = blocks sampleB ∧
    area sampleA = area sampleB ∧
    ramp sampleA = 2 ∧
    ramp sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
