import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def mx (x : V) := x.foldl max 0
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def circ (x : V) (i : Nat) := atN x (i % x.length)
def win (x : V) (i n : Nat) := (List.range n).map fun j => circ x (i+j)
def words (n : Nat) (x : V) := sorted ((idx x).map fun i => code (win x i n))
def w4 := words 4
def ac (x : V) := (idx x).map fun d => ((idx x).map fun i => atN x i * circ x (i+d)).sum
def peak (x : V) := mx ((idx x).map fun i => (win x i 6).sum)
def sampleA : V := [0, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 1, 1]
def sampleB : V := [0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1]
theorem separation :
    ac sampleA = ac sampleB ∧
    w4 sampleA = w4 sampleB ∧
    peak sampleA = 4 ∧
    peak sampleB = 5 := by decide +kernel
#print axioms separation
end Witness
