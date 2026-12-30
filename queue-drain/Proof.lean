import Std
namespace Boundary
-- x measures new tokens per second. Both sides use tokens.
def charge (x : Nat) : Nat := 360+12*x
def allowance : Nat := 12*96

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 66 := by
  unfold charge allowance
  omega

theorem adjacent : charge 66 = 1152 ∧ allowance = 1152 ∧
    charge 67 = 1164 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 57 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
