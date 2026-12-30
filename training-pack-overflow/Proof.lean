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
  ((parts p x).map fun b => (b.sum-10)^2).sum
def scenarioA : V := [8, 4, 5, 1, 1, 1, 8]
def scenarioB : V := [2, 1, 1, 6, 4, 9, 9]
def robust : V := [3, 5]
def leftPlan : V := [2, 5]
def rightPlan : V := [4, 6]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 0 ∧ baseB = 9 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (49,55) ∧ loss leftPlan = (4,56) ∧ loss rightPlan = (64,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 55)) &&
        decide (56*q.1+60*q.2 ≥ 3584)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*4+y*56 < x*49+y*55 ∨ x*64+y*0 < x*49+y*55 := by omega

theorem blend :
    64*4+52*64 = 3584 ∧ 64*56+52*0 = 3584 ∧
    3584 < 116*min 49 55 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
