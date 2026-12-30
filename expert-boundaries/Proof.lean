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
  let a := (p.map (get x)).sum
  5*max a (x.sum-a)+3*((List.range 6).filter fun i => p.contains i != p.contains (i+1)).length
def scenarioA : V := [5, 7, 7, 1, 9, 3, 1]
def scenarioB : V := [2, 2, 1, 4, 2, 8, 9]
def robust : V := [0, 4, 6]
def leftPlan : V := [0, 4, 5]
def rightPlan : V := [3, 4, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 35 ∧ baseA = 91 ∧ baseB = 76 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (11,11) ∧ loss leftPlan = (3,13) ∧ loss rightPlan = (15,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 11)) &&
        decide (13*q.1+12*q.2 ≥ 195)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*3+y*13 < x*11+y*11 ∨ x*15+y*0 < x*11+y*11 := by omega

theorem blend :
    15*3+10*15 = 195 ∧ 15*13+10*0 = 195 ∧
    195 < 25*min 11 11 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
