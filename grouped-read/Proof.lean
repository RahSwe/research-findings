import Std
namespace Boundary
-- x measures reads per shared row. Both sides use KiB.
def charge (x : Nat) : Nat := x*(13*32768+39*2048)
def allowance : Nat := 1048576

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 2 := by
  unfold charge allowance
  omega

theorem adjacent : charge 2 = 1011712 ∧ allowance = 1048576 ∧
    charge 3 = 1517568 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 1 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
