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
def w5 := words 5
def ac (x : V) := (idx x).map fun d => ((idx x).map fun i => atN x i * circ x (i+d)).sum
def gaps (x : V) := sorted (((idx x).filter (fun i => atN x i == 1)).map fun i =>
  1 + ((idx x).find? fun j => circ x (i+1+j) == 1).getD 0)
def traffic (x : V) := (idx x).map fun i =>
  circ x (i+x.length-1)*(1-atN x i) + atN x i*circ x (i+1)
def relax : Nat → V → Nat
 | 0,_ => 0
 | k+1,x => if atN (ac x) 1 == 2*x.sum-x.length then 0 else 1 + relax k (traffic x)
def jam (x : V) := relax x.length x
def sampleA : V := [0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 0, 1]
def sampleB : V := [0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1]
theorem separation :
    ac sampleA = ac sampleB ∧
    w5 sampleA = w5 sampleB ∧
    gaps sampleA = gaps sampleB ∧
    jam sampleA = 2 ∧
    jam sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
