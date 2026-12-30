import Std
namespace Tournament
def a : List Int := [0,1,-8,28,-56,70,-56,28,-8,1]
def b : List Int := [1,-8,28,-56,70,-56,28,-8,1,0]
def die (v : List Int) := v.map (71 + ·)
def plain := List.replicate 10 (71 : Int)
def moment (d : List Int) (k : Nat) :=
  ((List.range 10).map fun i => d.getD i 0 * (i:Int)^k).sum
def margin (d e : List Int) :=
  ((List.range 10).map fun i => ((List.range 10).map fun j =>
    d.getD i 0 * e.getD j 0 * (if i > j then 1 else if i < j then -1 else 0)).sum).sum
theorem matching :
    (die a ++ die b).all (fun x => x > 0) = true ∧
    (List.range 8).map (moment (die a)) = (List.range 8).map (moment plain) ∧
    (List.range 8).map (moment (die b)) = (List.range 8).map (moment plain) := by
  decide +kernel
theorem isolation :
    margin (die a) (die b) = 1430 ∧ margin (die b) (die a) = -1430 ∧
    margin (die a) plain = 0 ∧ margin plain (die a) = 0 ∧
    margin (die b) plain = 0 ∧ margin plain (die b) = 0 ∧
    margin plain plain = 0 := by decide +kernel
#print axioms matching
#print axioms isolation
end Tournament

namespace Sharp
def laws : List (List Nat) :=  [[5192397, 4536027, 7161507, 1035387, 10224567, 1035387, 7161507, 4536027, 5192397, 5119467, 5119467, 5119467], [5119467, 5119416, 5119875, 5118039, 5122323, 5115897, 5122323, 5118039, 5119875, 5119416, 5119467, 5119467], [5119467, 5221518, 4375989, 7393455, 1446651, 8178957, 4509711, 3892815, 6345099, 4638078, 5192397, 5119467], [5046152, 5705723, 3068759, 9217990, 1, 9214327, 3066031, 5717845, 5032864, 5126903, 5117267, 5119742], [5119852, 5014651, 5871205, 2832464, 8803793, 2052767, 5737763, 6332609, 3907100, 5593471, 5048737, 5119192]]
def moment (d : List Nat) (k : Nat) :=
  ((List.range 12).map fun i => d.getD i 0 * i^k).sum
def wins (a b : List Nat) :=
  ((List.range 12).map fun i => a.getD i 0 * (b.take i).sum).sum
def gap (a b : List Nat) := (wins a b : Int) - (wins b a : Int)
theorem uniformThroughSeven : laws.length = 5 ∧ laws.all (fun d =>
    d.length == 12 && d.all (· > 0) &&
    ((List.range 8).map (moment d) == (List.range 8).map (moment (List.replicate 12 5119467)))) := by
  decide +kernel
theorem cyclic :
    (laws.map fun a => laws.map fun b => gap a b) =
    [[0,5318784900,5318784900,-5318784900,-5318784900],
     [-5318784900,0,5318784900,5318784900,-5318784900],
     [-5318784900,-5318784900,0,5318784900,5318784900],
     [5318784900,-5318784900,-5318784900,0,5318784900],
     [5318784900,5318784900,-5318784900,-5318784900,0]] := by decide +kernel
#print axioms uniformThroughSeven
#print axioms cyclic
end Sharp
