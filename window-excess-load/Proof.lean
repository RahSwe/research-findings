import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def put (a : Nat) : V → V
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::put a bs
def sorted (x : V) := x.foldr put []
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def circ (x : V) (i : Nat) := atN x (i % x.length)
def win (x : V) (i n : Nat) := (List.range n).map fun j => circ x (i+j)
def words (n : Nat) (x : V) := sorted ((idx x).map fun i => code (win x i n))
def w3 := words 3
def ac (x : V) := (idx x).map fun d => ((idx x).map fun i => atN x i * circ x (i+d)).sum
def overload (x : V) := ((idx x).map fun i => (win x i 5).sum - 2).sum
def sampleA : V := [0, 0, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1]
def sampleB : V := [0, 0, 0, 0, 1, 1, 1, 0, 0, 1, 1, 1]
theorem separation :
    ac sampleA = ac sampleB ∧
    w3 sampleA = w3 sampleB ∧
    overload sampleA = 6 ∧
    overload sampleB = 8 := by decide +kernel
#print axioms separation
end Witness
