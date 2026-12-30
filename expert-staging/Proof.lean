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
  ((idx p).map fun i => (get x i-get p i)*(1+get x (i+3))).sum
def scenarioA : V := [2, 2, 2, 2, 2, 8, 7]
def scenarioB : V := [9, 3, 1, 5, 4, 6, 8]
def robust : V := [4, 0, 2]
def leftPlan : V := [2, 2, 2]
def rightPlan : V := [3, 2, 1]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 28 ∧ baseA = 0 ∧ baseB = 39 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (6,6) ∧ loss leftPlan = (0,8) ∧ loss rightPlan = (9,2) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 6)) &&
        decide (6*q.1+9*q.2 ≥ 72)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*8 < x*6+y*6 ∨ x*9+y*2 < x*6+y*6 := by omega

theorem blend :
    7*0+8*9 = 72 ∧ 7*8+8*2 = 72 ∧
    72 < 15*min 6 6 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
