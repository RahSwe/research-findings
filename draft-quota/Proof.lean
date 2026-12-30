import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def splits (n : Nat) := (List.range (n+1)).flatMap fun i =>
  (List.range (n-i+1)).map fun j => [i,j,n-i-j]
def menu := splits 6
def cost (p x : V) : Nat :=
  ((idx p).map fun i => get x (i+3)*(get p i-get x i)^2+(10-get x (i+3))*(get x i-get p i)).sum
def scenarioA : V := [4, 7, 1, 8, 1, 2, 7]
def scenarioB : V := [3, 9, 7, 7, 8, 1, 5]
def robust : V := [2, 2, 2]
def leftPlan : V := [0, 4, 2]
def rightPlan : V := [0, 3, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 28 ∧ baseA = 25 ∧ baseB = 36 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (26,26) ∧ loss leftPlan = (12,28) ∧ loss rightPlan = (27,21) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 26)) &&
        decide (7*q.1+15*q.2 ≥ 504)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*12+y*28 < x*26+y*26 ∨ x*27+y*21 < x*26+y*26 := by omega

theorem blend :
    6*12+16*27 = 504 ∧ 6*28+16*21 = 504 ∧
    504 < 22*min 26 26 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
