import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def menu := pairs (List.range 7)
def cost (p x : V) : Nat :=
  ((idx x).map fun i => if p.contains i then 0 else get x i - (if i==0 then 0 else get x (i-1))).sum
def scenarioA : V := [8, 1, 2, 8, 1, 3, 2]
def scenarioB : V := [1, 9, 3, 8, 3, 4, 1]
def robust : V := [0, 1]
def leftPlan : V := [0, 3]
def rightPlan : V := [1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 3 ∧ baseB = 2 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (6,4) ∧ loss leftPlan = (0,7) ∧ loss rightPlan = (8,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 6)) &&
        decide (7*q.1+8*q.2 ≥ 56)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*7 < x*6+y*4 ∨ x*8+y*0 < x*6+y*4 := by omega

theorem blend :
    8*0+7*8 = 56 ∧ 8*7+7*0 = 56 ∧
    56 < 15*min 6 4 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
