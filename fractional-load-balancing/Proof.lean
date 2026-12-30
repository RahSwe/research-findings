import Std
namespace Witness
abbrev V := List Nat
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def num (x : V) := x.length
def ext := firstLast
def sq (x : V) := (x.map (· ^ 2)).sum
def kinds (x : V) := x.eraseDups.length
def waste (x : V) := (x.map fun i => x.length*i-x.sum).sum
def sampleA : V := [4, 4, 2, 2, 2, 1, 1]
def sampleB : V := [4, 3, 3, 3, 1, 1, 1]
theorem separation :
    num sampleA = num sampleB ∧
    ext sampleA = ext sampleB ∧
    sq sampleA = sq sampleB ∧
    kinds sampleA = kinds sampleB ∧
    waste sampleA = 24 ∧
    waste sampleB = 27 := by decide +kernel
#print axioms separation
end Witness
