import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def parts (p x : V) :=
  [x.take (get p 0), (x.take (get p 1)).drop (get p 0),x.drop (get p 1)]
def menu := pairs ((List.range 7).drop 1)
def cost (p x : V) : Nat :=
  ((parts p x).map fun b => b.sum^2).sum
def scenarioA : V := [2, 1, 7, 8, 3, 8, 6]
def scenarioB : V := [9, 8, 6, 1, 7, 8, 9]
def robust : V := [3, 6]
def leftPlan : V := [3, 5]
def rightPlan : V := [2, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 417 ∧ baseB = 774 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (80,92) ∧ loss leftPlan = (0,108) ∧ loss rightPlan = (112,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 92)) &&
        decide (108*q.1+112*q.2 ≥ 12096)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*108 < x*80+y*92 ∨ x*112+y*0 < x*80+y*92 := by omega

theorem blend :
    112*0+108*112 = 12096 ∧ 112*108+108*0 = 12096 ∧
    12096 < 220*min 80 92 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
