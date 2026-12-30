import Std
namespace Ising
abbrev Graph := List (Nat × Nat)
def a : Graph := [(0,4),(1,2),(1,3),(1,4),(2,5),(2,6),(5,6)]
def b : Graph := [(0,1),(0,4),(1,2),(1,4),(2,3),(3,6),(4,5)]
def bit (s i : Nat) := (s >>> i) % 2
def cut (g : Graph) (s : Nat) :=
  (g.map fun (i,j) => (bit s i + bit s j) % 2).sum
def mass (s : Nat) := ((List.range 7).map (bit s)).sum
-- Seven-edge graph, 128 states. Base 256 stores each joint count without carry.
def eqHist (g : Graph) := ((List.range 128).map fun s =>
    256 ^ (8 * mass s + cut g s)).sum
-- The 896 directed moves have coefficients below 1024.
def moves (g : Graph) := ((List.range 128).map fun s =>
    ((List.range 7).map fun i => 1024 ^ (max (cut g s) (cut g (s ^^^ (1 <<< i))))).sum).sum
set_option maxHeartbeats 6000000
theorem sameEquilibrium : eqHist a = eqHist b := by decide +kernel
theorem dynamicGap : moves b + 4*(1024^2 + 1024^5) =
    moves a + 4*(1024^1 + 1024^6) := by decide +kernel
theorem factor (x : Int) :
    4*(x^2 + x^5 - x - x^6) = -4*x*(1-x)*(1-x^4) := by grind
#print axioms sameEquilibrium
#print axioms dynamicGap
#print axioms factor
end Ising
