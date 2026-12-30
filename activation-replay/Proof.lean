import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def simulate (x : V) (step : Nat → Nat → Nat × Nat) :=
  ((idx x).foldl (fun (s,c) i => let z := step s i; (z.1,c+z.2)) (0,0)).2
def menu := pairs (List.range 7)
def cost (p x : V) : Nat :=
  simulate x fun q i =>
    let z := if p.contains i then 0 else q+get x i
    (z,z)
def scenarioA : V := [1, 4, 5, 8, 2, 8, 2]
def scenarioB : V := [5, 5, 1, 7, 7, 2, 6]
def robust : V := [2, 4]
def leftPlan : V := [3, 5]
def rightPlan : V := [1, 4]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 20 ∧ baseB = 24 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (12,8) ∧ loss leftPlan = (0,15) ∧ loss rightPlan = (17,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 12)) &&
        decide (15*q.1+17*q.2 ≥ 255)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*15 < x*12+y*8 ∨ x*17+y*0 < x*12+y*8 := by omega

theorem blend :
    17*0+15*17 = 255 ∧ 17*15+15*0 = 255 ∧
    255 < 32*min 12 8 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
