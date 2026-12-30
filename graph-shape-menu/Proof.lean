import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def triples (v : V) := (pairs v).flatMap fun p =>
  (v.filter (· > get p 1)).map fun k => p ++ [k]
def menu := triples (List.range 7)
def cost (p x : V) : Nat :=
  (x.map fun v => (mn ((9 :: p.map (· + 1)).filter (· ≥ v)))^2 - v^2).sum
def scenarioA : V := [7, 9, 6, 3, 2, 6, 3]
def scenarioB : V := [1, 6, 8, 4, 2, 1, 3]
def robust : V := [2, 3, 6]
def leftPlan : V := [2, 5, 6]
def rightPlan : V := [1, 3, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 35 ∧ baseA = 5 ∧ baseB = 30 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (26,21) ∧ loss leftPlan = (0,28) ∧ loss rightPlan = (41,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 26)) &&
        decide (28*q.1+41*q.2 ≥ 1148)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*28 < x*26+y*21 ∨ x*41+y*0 < x*26+y*21 := by omega

theorem blend :
    41*0+28*41 = 1148 ∧ 41*28+28*0 = 1148 ∧
    1148 < 69*min 26 21 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
