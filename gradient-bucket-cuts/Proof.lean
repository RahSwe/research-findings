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
  ((parts p x).foldl (fun (clock,done) b =>
    let z := clock+b.sum
    (z,max z done+3+b.length*2)) (0,0)).2
def scenarioA : V := [8, 3, 7, 2, 3, 9, 1]
def scenarioB : V := [1, 9, 2, 5, 1, 1, 1]
def robust : V := [2, 4]
def leftPlan : V := [2, 5]
def rightPlan : V := [1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 15 ∧ baseA = 40 ∧ baseB = 31 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (2,2) ∧ loss leftPlan = (0,3) ∧ loss rightPlan = (4,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 2)) &&
        decide (3*q.1+4*q.2 ≥ 12)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*3 < x*2+y*2 ∨ x*4+y*0 < x*2+y*2 := by omega

theorem blend :
    4*0+3*4 = 12 ∧ 4*3+3*0 = 12 ∧
    12 < 7*min 2 2 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
