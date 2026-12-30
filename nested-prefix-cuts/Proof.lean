import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mx (x : V) := x.foldl max 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def menu := pairs (List.range 7)
def cost (p x : V) : Nat :=
  ((idx x).map fun i => get x i * (i+1 - mx ((p.filter (· ≤ i)).map (· + 1)))).sum
def scenarioA : V := [8, 8, 3, 3, 7, 5, 7]
def scenarioB : V := [5, 4, 6, 8, 5, 9, 9]
def robust : V := [2, 4]
def leftPlan : V := [1, 4]
def rightPlan : V := [2, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 36 ∧ baseB = 40 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (10,8) ∧ loss leftPlan = (0,14) ∧ loss rightPlan = (12,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 10)) &&
        decide (14*q.1+12*q.2 ≥ 168)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*14 < x*10+y*8 ∨ x*12+y*0 < x*10+y*8 := by omega

theorem blend :
    12*0+14*12 = 168 ∧ 12*14+14*0 = 168 ∧
    168 < 26*min 10 8 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
