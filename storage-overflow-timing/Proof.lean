import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def ends := firstLast
def hist (k : Nat) (x : V) :=
  sorted ((List.range (x.length+1-k)).map fun i => code ((x.drop i).take k))
def steps := hist 2
def area (x : V) := ((idx x).map fun i => i*atN x i).sum
def cost (step : Nat → Nat → Nat × Nat) (x : V) :=
  (x.foldl (fun (s,c) v => let t := step s v; (t.1,c+t.2)) (0,0)).2
def spill := cost fun s v => (min 2 (s+v-1),s+v-3)
def sampleA : V := [0, 2, 2, 0, 0, 0, 2, 2]
def sampleB : V := [0, 0, 2, 2, 2, 0, 0, 2]
theorem separation :
    ends sampleA = ends sampleB ∧
    steps sampleA = steps sampleB ∧
    area sampleA = area sampleB ∧
    spill sampleA = 0 ∧
    spill sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
