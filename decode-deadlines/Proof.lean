import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def perms : Nat → V → List V
  | 0,_ => [[]]
  | k+1,v => v.flatMap fun i => (perms k (v.erase i)).map (i :: ·)
def menu := perms 4 (List.range 4)
def cost (p x : V) : Nat :=
  (p.foldl (fun (clock,c) j =>
    let v := clock + get x j
    (v,c+(v-4*(j+1)))) (0,0)).2
def scenarioA : V := [5, 3, 9, 9, 5, 8, 5]
def scenarioB : V := [9, 7, 4, 9, 7, 5, 6]
def robust : V := [1, 0, 2, 3]
def leftPlan : V := [0, 1, 2, 3]
def rightPlan : V := [1, 2, 0, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 24 ∧ baseA = 16 ∧ baseB = 29 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (3,4) ∧ loss leftPlan = (0,5) ∧ loss rightPlan = (7,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 4)) &&
        decide (5*q.1+7*q.2 ≥ 35)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*5 < x*3+y*4 ∨ x*7+y*0 < x*3+y*4 := by omega

theorem blend :
    7*0+5*7 = 35 ∧ 7*5+5*0 = 35 ∧
    35 < 12*min 3 4 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
