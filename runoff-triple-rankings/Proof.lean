import Std
namespace Runoff
def put {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y :: ys => if le x y then x :: y :: ys else y :: put le x ys
def sortN (xs : List Nat) := xs.foldr (put (fun i j => decide (i ≤ j))) []
abbrev Profile := List (List Nat)
-- A through E are 0 through 4.
def base : Profile := [[3,0,1,2,4]] ++ List.replicate 3 [0,1,2,3,4] ++
  List.replicate 4 [1,0,2,3,4] ++ List.replicate 4 [2,0,1,3,4] ++ List.replicate 7 [4,0,1,2,3]
def x : Profile := [[3,0,1,2,4],[2,4,0,1,3],[4,1,0,2,3],[2,3,1,0,4]]
def y : Profile := [[3,1,0,2,4],[2,4,1,0,3],[4,0,1,2,3],[2,3,0,1,4]]
def allC := List.range 5
def valid (p : Profile) := p.all fun b => sortN b == allC
def ranks (p : Profile) := allC.map fun i => sortN (p.map fun b => b.idxOf i)
def triples (p : Profile) :=
  ((List.range 32).map (fun m => allC.filter fun i => m.testBit i) |>.filter
    (fun s => s.length == 3)).map fun s =>
    sortN (p.map fun b => (b.filter (s.contains ·)).foldl (fun u i => 5*u+i) 0)
def roundCounts (p : Profile) (s : List Nat) :=
  let votes := p.map fun b => (b.find? (s.contains ·)).getD 5
  (s.map fun i => (votes.count i,i)).foldr (put (fun i j => decide (i.1 ≤ j.1))) []
def trace (p : Profile) : Nat → List Nat → List (List (Nat × Nat))
  | 0, _ => []
  | n+1, s => let t := roundCounts p s
              t :: trace p n (s.erase (t.headD (0,5)).2)
set_option maxHeartbeats 12000000
theorem sameData : valid (base ++ x) ∧ valid (base ++ y) ∧ ranks x = ranks y ∧
    triples x = triples y ∧ (triples x).length = 10 := by decide +kernel
theorem paths : trace (base ++ x) 4 allC =
    [[(2,3),(3,0),(4,1),(6,2),(8,4)],[(4,1),(5,0),(6,2),(8,4)],
     [(6,2),(8,4),(9,0)],[(9,4),(14,0)]] ∧
    trace (base ++ y) 4 allC =
    [[(2,3),(3,0),(4,1),(6,2),(8,4)],[(4,0),(5,1),(6,2),(8,4)],
     [(6,2),(8,4),(9,1)],[(9,4),(14,1)]] := by decide +kernel
#print axioms sameData
#print axioms paths
end Runoff
