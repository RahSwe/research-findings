import Std
namespace Boundary
-- x measures prefill rows. Both sides use microseconds.
def charge (x : Nat) : Nat := 2800+7*x+600
def allowance : Nat := 10000

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 942 := by
  unfold charge allowance
  omega

theorem adjacent : charge 942 = 9994 ∧ allowance = 10000 ∧
    charge 943 = 10001 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 812 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
