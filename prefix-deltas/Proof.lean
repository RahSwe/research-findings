import Std
namespace Boundary
-- x measures additional overhead in KiB. Both sides use KiB.
def charge (x : Nat) : Nat := 13*24576+4*13*8192+x
def allowance : Nat := 4*13*32768

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 958464 := by
  unfold charge allowance
  omega

theorem adjacent : charge 958464 = 1703936 ∧ allowance = 1703936 ∧
    charge 958465 = 1703937 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 803560 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
