import Std
namespace Boundary
-- x measures fixed restore microseconds. Both sides use microseconds.
def charge (x : Nat) : Nat := x+91392
def allowance : Nat := 16384*12

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 105216 := by
  unfold charge allowance
  omega

theorem adjacent : charge 105216 = 196608 ∧ allowance = 196608 ∧
    charge 105217 = 196609 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 87342 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
