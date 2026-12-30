import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mx (x : V) := x.foldl max 0
def mn (x : V) := x.foldl min (x.headD 0)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def parts (p x : V) :=
  [x.take (get p 0), (x.take (get p 1)).drop (get p 0),x.drop (get p 1)]
def menu := pairs ((List.range 7).drop 1)
def cost (p x : V) : Nat :=
  mx ((parts p x).map List.sum)
def scenarioA : V := [5, 6, 3, 2, 5, 6, 6]
def scenarioB : V := [9, 8, 3, 4, 4, 1, 2]
def robust : V := [1, 4]
def leftPlan : V := [2, 5]
def rightPlan : V := [1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 12 ∧ baseB = 11 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (5,4) ∧ loss leftPlan = (0,6) ∧ loss rightPlan = (7,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 5)) &&
        decide (6*q.1+7*q.2 ≥ 42)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*6 < x*5+y*4 ∨ x*7+y*0 < x*5+y*4 := by omega

theorem blend :
    7*0+6*7 = 42 ∧ 7*6+6*0 = 42 ∧
    42 < 13*min 5 4 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
