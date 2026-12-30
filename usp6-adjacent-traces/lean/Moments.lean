import Std
/- USp(6) Weyl coefficient calculation. Start with the alternating
   sine determinant of exponents (1,2,3). Each power trace shifts one
   exponent up or down. Integrating against the original determinant
   gives the signed permutation coefficient by sine orthogonality. -/
def s (x i : Int) : Int := if x == i then 1 else if x == -i then -1 else 0
def minor (y z i j : Int) := s y i * s z j - s y j * s z i
def det (x y z : Int) : Int :=
  if x.natAbs > 3 || y.natAbs > 3 || z.natAbs > 3 then 0 else
  s x 1 * minor y z 2 3 - s x 2 * minor y z 1 3 + s x 3 * minor y z 1 2
def walk : List Int → Int → Int → Int → Int
  | [], x,y,z => det x y z
  | n::ns,x,y,z =>
    walk ns (x+n) y z + walk ns (x-n) y z +
    walk ns x (y+n) z + walk ns x (y-n) z +
    walk ns x y (z+n) + walk ns x y (z-n)
def M (ns : List Int) := walk ns 1 2 3
def noise (h : Int) := M [9,10,9+h,10+h] - M [9,10,1] - M [9+h,10+h,1] + M [1,1]
set_option maxHeartbeats 8000000
theorem base : M [1,1] = 1 ∧ M [9,1] = 0 ∧ M [10,1] = 0 ∧
    M [9,10] = 0 ∧ M [9,10,1] = 1 := by decide +kernel
def lags := (List.range 9).map fun (h : Nat) => noise h
theorem table : lags = [26,-9,-1,0,-2,-1,0,0,0] := by decide +kernel
#print axioms base
#print axioms table
