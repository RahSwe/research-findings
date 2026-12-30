import Std
namespace RingSample
def x : List Nat := [0,1,2,3,8,10,15,16,17,18,24,26,32,34,37,39,40,42,48,50,51,53,56,58,64,66]
def y : List Nat := [0,1,2,8,10,13,15,16,18,24,26,32,34,35,37,40,42,48,49,50,51,56,58,64,66,71]
def sites := List.range 72
def pack (w : Nat) (s : List Nat) : Nat := (s.map fun i => 1 <<< (w*i)).sum
def rotate (w a i : Nat) := ((a ||| (a <<< (72*w))) >>> (w*i)) % (1 <<< (72*w))
-- Digit j in row i counts sites u occupied together with u+i and u+j.
def triples (s : List Nat) :=
  let a := pack 5 s
  sites.map fun i => (s.map fun u =>
    let r := rotate 5 a u
    if r.testBit (5*i) then r else 0).sum
def windows (k : Nat) (s : List Nat) :=
  (sites.map fun i => 1 <<< (7 * (rotate 1 (pack 1 s) i % (1 <<< k)))).sum
def four (s : List Nat) := (s.filter fun u =>
  let r := rotate 1 (pack 1 s) u
  r.testBit 1 && r.testBit 3 && r.testBit 12).length
def orbit (s : List Nat) := sites.map (rotate 1 (pack 1 s))
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem tripleEquality : triples x = triples y := by decide +kernel
theorem windowThreshold : windows 12 x = windows 12 y ∧
    windows 13 x ≠ windows 13 y := by decide +kernel
theorem separation : four x = 1 ∧ four y = 0 ∧
    pack 1 y ∉ orbit x ∧ pack 1 y ∉ orbit (x.map fun i => (72-i)%72) := by decide +kernel
#print axioms tripleEquality
#print axioms windowThreshold
#print axioms separation
end RingSample
