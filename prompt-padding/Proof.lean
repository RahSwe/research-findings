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
  ((parts p x).map fun b => b.length * mx b - b.sum).sum
def scenarioA : V := [9, 8, 5, 4, 7, 4, 6]
def scenarioB : V := [5, 3, 4, 6, 9, 9, 3]
def robust : V := [3, 4]
def leftPlan : V := [2, 4]
def rightPlan : V := [3, 6]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 6 ∧ baseB = 6 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (3,3) ∧ loss leftPlan = (0,4) ∧ loss rightPlan = (5,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 3)) &&
        decide (4*q.1+5*q.2 ≥ 20)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*4 < x*3+y*3 ∨ x*5+y*0 < x*3+y*3 := by omega

theorem blend :
    5*0+4*5 = 20 ∧ 5*4+4*0 = 20 ∧
    20 < 9*min 3 3 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
