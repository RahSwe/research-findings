import Std
namespace Witness
abbrev V := List Nat
def idx (x : V) := List.range x.length
def atN (x : V) (i : Nat) := x[i]?.getD 0
def diff (a b : Nat) := (a-b)+(b-a)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => (i,j)
def firstLast (x : V) := (x.headD 0,x.getLast?.getD 0)
def num (x : V) := x.length
def ext := firstLast
def sq (x : V) := (x.map (· ^ 2)).sum
def gini (x : V) := ((pairs (idx x)).map fun (i,j) => diff (atN x i) (atN x j)).sum
def major (x : V) := 1 + ((idx x).find? fun i => decide (2*(x.take (i+1)).sum > x.sum)).getD 0
def sampleA : V := [4, 4, 2, 2, 2, 1]
def sampleB : V := [4, 3, 3, 3, 1, 1]
theorem separation :
    num sampleA = num sampleB ∧
    ext sampleA = ext sampleB ∧
    sq sampleA = sq sampleB ∧
    gini sampleA = gini sampleB ∧
    major sampleA = 2 ∧
    major sampleB = 3 := by decide +kernel
#print axioms separation
end Witness
