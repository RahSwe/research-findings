import Std
namespace Boundary
-- x measures round microseconds. Both sides use microseconds.
def charge (x : Nat) : Nat := 100*x
def allowance : Nat := 420*2800

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 11760 := by
  unfold charge allowance
  omega

theorem adjacent : charge 11760 = 1176000 ∧ allowance = 1176000 ∧
    charge 11761 = 1176100 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 10690 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
