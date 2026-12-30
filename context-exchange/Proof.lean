import Std
namespace Boundary
-- x measures context tokens. Both sides use KiB.
def charge (x : Nat) : Nat := 9*(13*x+159744)
def allowance : Nat := 7*585728

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 22755 := by
  unfold charge allowance
  omega

theorem adjacent : charge 22755 = 4100031 ∧ allowance = 4100096 ∧
    charge 22756 = 4100148 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 19569 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
