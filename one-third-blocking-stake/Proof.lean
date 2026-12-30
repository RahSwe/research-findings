import Std
namespace Witness
abbrev V := List Nat
def count (p : Nat → Bool) (x : V) := (x.filter p).length
def num (x : V) := x.length
def sq (x : V) := (x.map (· ^ 2)).sum
def cube (x : V) := (x.map (· ^ 3)).sum
def kinds (x : V) := x.eraseDups.length
def veto (x : V) := count (fun i => decide (3*i > x.sum)) x
def sampleA : V := [7, 7, 4, 2, 2, 1]
def sampleB : V := [8, 5, 4, 4, 1, 1]
theorem separation :
    num sampleA = num sampleB ∧
    sq sampleA = sq sampleB ∧
    cube sampleA = cube sampleB ∧
    kinds sampleA = kinds sampleB ∧
    veto sampleA = 0 ∧
    veto sampleB = 1 := by decide +kernel
#print axioms separation
end Witness
