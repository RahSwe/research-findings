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
  (p.foldl (fun (a,b) j =>
    let z := a+get x j
    (z,max z b+get x (6-j))) (0,0)).2
def scenarioA : V := [8, 3, 5, 7, 7, 7, 3]
def scenarioB : V := [1, 4, 9, 8, 9, 7, 9]
def robust : V := [1, 0, 2, 3]
def leftPlan : V := [1, 2, 3, 0]
def rightPlan : V := [0, 1, 2, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 24 ∧ baseA = 27 ∧ baseB = 34 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (3,3) ∧ loss leftPlan = (0,5) ∧ loss rightPlan = (5,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 3)) &&
        decide (5*q.1+5*q.2 ≥ 25)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*5 < x*3+y*3 ∨ x*5+y*0 < x*3+y*3 := by omega

theorem blend :
    5*0+5*5 = 25 ∧ 5*5+5*0 = 25 ∧
    25 < 10*min 3 3 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
