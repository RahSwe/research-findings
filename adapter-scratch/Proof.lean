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
  ((parts p x).map fun b => b.length * (mx b)^2).sum
def scenarioA : V := [2, 8, 6, 7, 8, 8, 6]
def scenarioB : V := [2, 5, 1, 2, 2, 1, 5]
def robust : V := [2, 4]
def leftPlan : V := [1, 6]
def rightPlan : V := [2, 6]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 360 ∧ baseB = 91 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (58,42) ∧ loss leftPlan = (0,63) ∧ loss rightPlan = (60,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 58)) &&
        decide (63*q.1+60*q.2 ≥ 3780)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*63 < x*58+y*42 ∨ x*60+y*0 < x*58+y*42 := by omega

theorem blend :
    60*0+63*60 = 3780 ∧ 60*63+63*0 = 3780 ∧
    3780 < 123*min 58 42 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
