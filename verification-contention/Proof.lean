import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def pairs (v : V) := v.flatMap fun i => (v.filter (· > i)).map fun j => [i,j]
def triples (v : V) := (pairs v).flatMap fun p =>
  (v.filter (· > get p 1)).map fun k => p ++ [k]
def menu := triples (List.range 7)
def cost (p x : V) : Nat :=
  ((idx x).map fun i => if p.contains i then 0 else (get x i)^2).sum +
    12*((pairs p).filter fun z => get z 1 == get z 0 + 1).length
def scenarioA : V := [5, 8, 9, 4, 3, 9, 5]
def scenarioB : V := [3, 6, 4, 9, 5, 8, 6]
def robust : V := [2, 3, 5]
def leftPlan : V := [1, 2, 5]
def rightPlan : V := [1, 3, 5]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 35 ∧ baseA = 87 ∧ baseB = 86 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (48,32) ∧ loss leftPlan = (0,77) ∧ loss rightPlan = (53,0) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 48)) &&
        decide (77*q.1+53*q.2 ≥ 4081)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*77 < x*48+y*32 ∨ x*53+y*0 < x*48+y*32 := by omega

theorem blend :
    53*0+77*53 = 4081 ∧ 53*77+77*0 = 4081 ∧
    4081 < 130*min 48 32 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
