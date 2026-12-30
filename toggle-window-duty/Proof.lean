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
def code (x : V) := x.foldl (fun a b => 4*a+b) 0
def circ (x : V) (i : Nat) := atN x (i % x.length)
def win (x : V) (i n : Nat) := (List.range n).map fun j => circ x (i+j)
def words (n : Nat) (x : V) := sorted ((idx x).map fun i => code (win x i n))
def w4 := words 4
def gaps (x : V) := sorted (((idx x).filter (fun i => atN x i == 1)).map fun i =>
  1 + ((idx x).find? fun j => circ x (i+1+j) == 1).getD 0)
def parity (x : V) := count (fun i => (win x i 6).sum % 2 == 1) (idx x)
def sampleA : V := [0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 1]
def sampleB : V := [0, 0, 0, 0, 1, 0, 1, 1, 0, 0, 1]
theorem separation :
    w4 sampleA = w4 sampleB ∧
    gaps sampleA = gaps sampleB ∧
    parity sampleA = 6 ∧
    parity sampleB = 8 := by decide +kernel
#print axioms separation
end Witness
