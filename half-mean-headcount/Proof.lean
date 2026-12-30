import Std
namespace Witness
abbrev V := List Nat
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def num (x : V) := x.length
def ext := firstLast
def sq (x : V) := (x.map (· ^ 2)).sum
def cube (x : V) := (x.map (· ^ 3)).sum
def poverty (x : V) := count (fun i => decide (2*x.length*i < x.sum)) x
def sampleA : V := [8, 8, 5, 4, 1, 1]
def sampleB : V := [8, 7, 7, 2, 2, 1]
theorem separation :
    num sampleA = num sampleB ∧
    ext sampleA = ext sampleB ∧
    sq sampleA = sq sampleB ∧
    cube sampleA = cube sampleB ∧
    poverty sampleA = 2 ∧
    poverty sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
