import Std
namespace Efficiency
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
abbrev V := List Nat
def get (x : V) (i : Nat) := x[i]?.getD 0
def mn (x : V) := x.foldl min (x.headD 0)
def idx (x : V) := List.range x.length
def splits (n : Nat) := (List.range (n+1)).flatMap fun i =>
  (List.range (n-i+1)).map fun j => [i,j,n-i-j]
def menu := splits 6
def cost (p x : V) : Nat :=
  ((idx p).map fun i => (get x (2*i)+get x (2*i+1)-3*get p i)^2).sum
def scenarioA : V := [6, 2, 6, 3, 9, 8, 1]
def scenarioB : V := [1, 6, 1, 3, 1, 2, 4]
def robust : V := [1, 2, 3]
def leftPlan : V := [1, 1, 4]
def rightPlan : V := [2, 1, 3]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 28 ∧ baseA = 86 ∧ baseB = 0 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (12,16) ∧ loss leftPlan = (0,17) ∧ loss rightPlan = (18,2) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 16)) &&
        decide (15*q.1+18*q.2 ≥ 306)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*17 < x*12+y*16 ∨ x*18+y*2 < x*12+y*16 := by omega

theorem blend :
    16*0+17*18 = 306 ∧ 16*17+17*2 = 306 ∧
    306 < 33*min 12 16 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
