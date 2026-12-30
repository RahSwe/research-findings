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
  let r := (idx x).map fun i => if p.contains i then (get x i+1)/2 else get x i
  3*mx r + (r.map (· ^ 2)).sum
def scenarioA : V := [8, 1, 2, 8, 1, 3, 2]
def scenarioB : V := [1, 9, 3, 8, 3, 4, 1]
def robust : V := [3, 5]
def leftPlan : V := [0, 3]
def rightPlan : V := [1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 63 ∧ baseB = 92 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (55,56) ∧ loss leftPlan = (0,68) ∧ loss rightPlan = (60,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 56)) &&
        decide (68*q.1+60*q.2 ≥ 4080)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*68 < x*55+y*56 ∨ x*60+y*0 < x*55+y*56 := by omega

theorem blend :
    60*0+68*60 = 4080 ∧ 60*68+68*0 = 4080 ∧
    4080 < 128*min 55 56 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
