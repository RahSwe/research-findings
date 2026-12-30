import Std
namespace Boundary
-- x measures extra round microseconds. Both sides use scaled microseconds.
def charge (x : Nat) : Nat := 400*(9000+x)
def allowance : Nat := 435*9000

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 787 := by
  unfold charge allowance
  omega

theorem adjacent : charge 787 = 3914800 ∧ allowance = 3915000 ∧
    charge 788 = 3915200 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 0 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
