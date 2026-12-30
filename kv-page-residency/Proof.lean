import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def triples (v : V) := (pairs v).flatMap fun p =>
  (v.filter (· > get p 1)).map fun k => p ++ [k]
def menu := triples (List.range 7)
def cost (p x : V) : Nat :=
  ((idx x).map fun i => if p.contains i then 0 else get x i * (1+i%3)).sum
def scenarioA : V := [5, 1, 7, 2, 8, 4, 3]
def scenarioB : V := [9, 9, 4, 1, 3, 9, 2]
def robust : V := [0, 2, 5]
def leftPlan : V := [2, 4, 5]
def rightPlan : V := [1, 2, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 35 ∧ baseA = 12 ∧ baseB = 18 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (11,9) ∧ loss leftPlan = (0,12) ∧ loss rightPlan = (14,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 11)) &&
        decide (12*q.1+14*q.2 ≥ 168)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*12 < x*11+y*9 ∨ x*14+y*0 < x*11+y*9 := by omega

theorem blend :
    14*0+12*14 = 168 ∧ 14*12+12*0 = 168 ∧
    168 < 26*min 11 9 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
