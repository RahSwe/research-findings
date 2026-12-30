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
def head (x : V) := x.take 2
def hist (k : Nat) (x : V) :=
  sorted ((List.range (x.length+1-k)).map fun i => code ((x.drop i).take k))
def steps := hist 2
def area (x : V) := ((idx x).map fun i => i*atN x i).sum
def ac (x : V) := (idx x).map fun d => ((idx x).map fun i => atN x i * atN x (i+d)).sum
def cost (step : Nat → Nat → Nat × Nat) (x : V) :=
  (x.foldl (fun (s,c) v => let t := step s v; (t.1,c+t.2)) (0,0)).2
def latch := cost fun s v => let z := if v == 1 then s else v/2; (z,z)
def sampleA : V := [0, 1, 1, 2, 0, 0, 2, 1]
def sampleB : V := [0, 1, 2, 0, 0, 2, 1, 1]
theorem separation :
    ends sampleA = ends sampleB ∧
    steps sampleA = steps sampleB ∧
    ac sampleA = ac sampleB ∧
    head sampleA = head sampleB ∧
    area sampleA = area sampleB ∧
    latch sampleA = 3 ∧
    latch sampleB = 4 := by decide +kernel
#print axioms separation
end Witness
