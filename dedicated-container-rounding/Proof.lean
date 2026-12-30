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
def slack (x : V) := (x.map fun i => (i+3)/4).sum
def sampleA : V := [5, 4, 4, 1, 1]
def sampleB : V := [5, 5, 2, 2, 1]
theorem separation :
    num sampleA = num sampleB ∧
    ext sampleA = ext sampleB ∧
    gini sampleA = gini sampleB ∧
    sq sampleA = sq sampleB ∧
    slack sampleA = 6 ∧
    slack sampleB = 7 := by decide +kernel
#print axioms separation
end Witness
