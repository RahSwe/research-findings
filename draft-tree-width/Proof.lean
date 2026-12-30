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
  ((idx p).map fun i => get x i*(9-min (get p i) (get x (i+3)))).sum
def scenarioA : V := [3, 2, 9, 2, 9, 4, 6]
def scenarioB : V := [2, 9, 9, 1, 5, 3, 5]
def robust : V := [1, 2, 3]
def leftPlan : V := [0, 2, 4]
def rightPlan : V := [0, 3, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 28 ∧ baseA = 84 ∧ baseB = 126 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (8,7) ∧ loss leftPlan = (2,9) ∧ loss rightPlan = (9,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 8)) &&
        decide (9*q.1+7*q.2 ≥ 81)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*2+y*9 < x*8+y*7 ∨ x*9+y*0 < x*8+y*7 := by omega

theorem blend :
    9*2+7*9 = 81 ∧ 9*9+7*0 = 81 ∧
    81 < 16*min 8 7 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
