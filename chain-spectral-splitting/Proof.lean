import Std
namespace Chain
def a : List Nat := [0,1,0,0,1,1,0,1]
def b : List Nat := [0,1,1,0,1,0,0,1]
def positions := List.range 8
def windows (x : List Nat) := positions.map fun k =>
  ((List.range (8-k)).map fun i => 16 ^ (((x.drop i).take (k+1)).sum)).sum
-- A diagonal visit contributes B, a second-neighbor hop B^9.
def B : Nat := 8388608
def step (x : List Nat) (u : Nat) (v : List Nat) := positions.map fun j =>
  B*x[j]!*v[j]! + (if j > 0 then v[j-1]! else 0) + v[j+1]?.getD 0 +
    u*((if j > 1 then v[j-2]! else 0) + v[j+2]?.getD 0)
def walk (x : List Nat) (u i : Nat) : Nat → List Nat → List Nat
  | 0, _ => []
  | n+1, v => let w := step x u v
              w[i]! :: walk x u i n w
def traces (x : List Nat) (u k : Nat) :=
  positions.foldl (fun acc i => List.zipWith (· + ·) acc
    (walk x u i k (positions.map fun j => if i == j then 1 else 0))) (List.replicate k 0)
set_option maxHeartbeats 20000000
set_option maxRecDepth 8000
theorem compositions : windows a = windows b := by decide +kernel
theorem nearest : traces a 0 8 = traces b 0 8 := by decide +kernel
theorem split : traces b (B^9) 6 =
    List.zipWith (· + ·) (traces a (B^9) 6) [0,0,0,0,0,6*B^38] := by decide +kernel
#print axioms compositions
#print axioms nearest
#print axioms split
end Chain
