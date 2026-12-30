import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def diff (a b : Nat) := a-b+(b-a)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def menu := pairs (List.range 7)
def cost (p x : V) : Nat :=
  ((idx x).map fun i => if p.contains i then 0 else get x i*(1+diff i 3)).sum
def scenarioA : V := [2, 2, 6, 1, 7, 6, 5]
def scenarioB : V := [7, 1, 1, 4, 5, 9, 4]
def robust : V := [0, 6]
def leftPlan : V := [5, 6]
def rightPlan : V := [0, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 41 ∧ baseB = 35 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (10,11) ∧ loss leftPlan = (0,12) ∧ loss rightPlan = (12,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 11)) &&
        decide (12*q.1+12*q.2 ≥ 144)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*12 < x*10+y*11 ∨ x*12+y*0 < x*10+y*11 := by omega

theorem blend :
    12*0+12*12 = 144 ∧ 12*12+12*0 = 144 ∧
    144 < 24*min 10 11 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
