import Std
namespace Coverage
def put {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y :: ys => if le x y then x :: y :: ys else y :: put le x ys
def sortN (xs : List Nat) := xs.foldr (put (fun i j => decide (i ≤ j))) []
def a : List Nat := [0,1,2,3,5,7,8,11,12]
def b : List Nat := [0,1,2,4,5,6,9,11,12]
def summary (s : List Nat) :=
  let distances := s.flatMap fun i => (s.filter (· > i)).map (· - i)
  let gaps := (s.zip s.tail).map fun (x,y) => y-x
  let nearest := s.map fun x => (((s.erase x).map fun y => (x-y)+(y-x)).min?).getD 0
  (sortN distances, sortN gaps, sortN nearest)
def best (s : List Nat) :=
  ((s.zip s.tail).map fun (x,y) => max x (12-y)).min?
set_option maxHeartbeats 6000000
theorem separation : summary a = summary b ∧ best a = some 5 ∧ best b = some 6 := by
  decide +kernel
#print axioms separation
end Coverage
