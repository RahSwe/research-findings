import Std
namespace Escape
-- Each row lists the neighbors of the vertex at its zero-based position.
def rows : List (List Nat) :=
  [[1,7,11,13],[0,2],[1,3],[2,4,5,6],[3],[3],[3],[0,8],[7,9],[8,10],[9],[0,12],[11],[0]]
def vertices := List.range 14
def seed (i : Nat) := vertices.map fun j => if i == j then 1 else 0
-- Incoming mass scaled by four each step. The rows are symmetric.
def step (x : List Nat) := rows.map fun row =>
  (row.map fun j => x[j]! * (4 / rows[j]!.length)).sum
def diag (i : Nat) : Nat → List Nat → List Nat
  | 0, _ => []
  | n+1, x => x[i]! :: diag i n (step x)
def leaves (x : List Nat) :=
  ((vertices.filter fun i => rows[i]!.length == 1).map fun i => x[i]!).sum
set_option maxHeartbeats 12000000
theorem treeData : (vertices.all fun i => (4 % rows[i]!.length == 0) &&
    vertices.all fun j => rows[i]!.contains j == rows[j]!.contains i) = true := by decide +kernel
theorem equalReturns : diag 2 14 (seed 2) = diag 7 14 (seed 7) := by decide +kernel
theorem exitGap : leaves (step (seed 2)) = 0 ∧ leaves (step (seed 7)) = 0 ∧
    leaves (step (step (seed 2))) = 6 ∧ leaves (step (step (seed 7))) = 2 := by decide +kernel
#print axioms treeData
#print axioms equalReturns
#print axioms exitGap
end Escape
