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
    let z := q + get x i
    let take := min z (if p.contains i then 8 else 3)
    (z-take,z-take+2*(take-5))
def scenarioA : V := [7, 8, 3, 2, 2, 7, 2]
def scenarioB : V := [2, 6, 4, 7, 5, 1, 5]
def robust : V := [1, 2]
def leftPlan : V := [0, 1]
def rightPlan : V := [1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 17 ∧ baseB = 13 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (8,9) ∧ loss leftPlan = (0,14) ∧ loss rightPlan = (10,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 9)) &&
        decide (14*q.1+10*q.2 ≥ 140)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*14 < x*8+y*9 ∨ x*10+y*0 < x*8+y*9 := by omega

theorem blend :
    10*0+14*10 = 140 ∧ 10*14+14*0 = 140 ∧
    140 < 24*min 8 9 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
