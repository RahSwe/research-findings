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
def spanCost (p x : V) (w : Nat → Nat) :=
  let z := p.foldl (fun (clock,c) j => let v := clock+get x j; (v,c+v*w j)) (0,0)
  z.2
def menu := perms 4 (List.range 4)
def cost (p x : V) : Nat :=
  spanCost p x (· + 1)
def scenarioA : V := [8, 4, 5, 1, 1, 1, 8]
def scenarioB : V := [2, 1, 1, 6, 4, 9, 9]
def robust : V := [1, 3, 2, 0]
def leftPlan : V := [3, 2, 1, 0]
def rightPlan : V := [2, 3, 1, 0]
def baseA := mn (menu.map fun p => cost p scenarioA)
def baseB := mn (menu.map fun p => cost p scenarioB)
def loss (p : V) := (cost p scenarioA-baseA, cost p scenarioB-baseB)

-- Exact finite certificate, including the supporting line for every plan.
theorem optimal :
    menu.length = 24 ∧ baseA = 60 ∧ baseB = 49 ∧
    robust ∈ menu ∧ leftPlan ∈ menu ∧ rightPlan ∈ menu ∧
    loss robust = (16,15) ∧ loss leftPlan = (0,22) ∧ loss rightPlan = (17,8) ∧
    (menu.all fun p =>
      let q := loss p
      (p == robust || decide (max q.1 q.2 > 16)) &&
        decide (14*q.1+17*q.2 ≥ 374)) = true := by decide +kernel

-- Every nonzero nonnegative integer weighting strictly favors another plan.
theorem excluded (x y : Nat) (positive : x+y > 0) :
    x*0+y*22 < x*16+y*15 ∨ x*17+y*8 < x*16+y*15 := by omega

theorem blend :
    9*0+22*17 = 374 ∧ 9*22+22*8 = 374 ∧
    374 < 31*min 16 15 := by decide +kernel
#print axioms optimal
#print axioms excluded
#print axioms blend
end Efficiency
