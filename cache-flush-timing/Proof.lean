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
    let z := q + get x i - 3 - (if p.contains i then 7 else 0)
    (z,z^2)
def scenarioA : V := [2, 1, 1, 9, 2, 8, 5]
def scenarioB : V := [6, 2, 9, 2, 7, 5, 3]
def robust : V := [3, 4]
def leftPlan : V := [3, 5]
def rightPlan : V := [2, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 21 ∧ baseA = 4 ∧ baseB = 22 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (70,63) ∧ loss leftPlan = (0,71) ∧ loss rightPlan = (91,8) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 70)) &&
        decide (63*q.1+91*q.2 ≥ 6461)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*71 < x*70+y*63 ∨ x*91+y*8 < x*70+y*63 := by omega

theorem blend :
    83*0+71*91 = 6461 ∧ 83*71+71*8 = 6461 ∧
    6461 < 154*min 70 63 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
