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
  ((parts p x).map fun b => ((8-b.sum%8)%8)^2).sum
def scenarioA : V := [4, 1, 7, 3, 9, 8, 8]
def scenarioB : V := [9, 2, 1, 3, 6, 3, 3]
def robust : V := [3, 6]
def leftPlan : V := [5, 6]
def rightPlan : V := [4, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 0 ∧ baseB = 9 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (32,48) ∧ loss leftPlan = (0,50) ∧ loss rightPlan = (50,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 48)) &&
        decide (50*q.1+50*q.2 ≥ 2500)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*50 < x*32+y*48 ∨ x*50+y*0 < x*32+y*48 := by omega

theorem blend :
    50*0+50*50 = 2500 ∧ 50*50+50*0 = 2500 ∧
    2500 < 100*min 32 48 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
