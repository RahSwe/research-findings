import Std
namespace Boundary
-- x measures history tokens. Both sides use KiB.
def charge (x : Nat) : Nat := 13*x
def allowance : Nat := 39*2048

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 6144 := by
  unfold charge allowance
  omega

theorem adjacent : charge 6144 = 79872 ∧ allowance = 79872 ∧
    charge 6145 = 79885 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 2048 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 5585 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
