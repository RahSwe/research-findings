import Std
namespace Boundary
-- x measures extra shared cost in MiB. Both sides use MiB.
def charge (x : Nat) : Nat := x+2*260+2*572
def allowance : Nat := 4*572

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 624 := by
  unfold charge allowance
  omega

theorem adjacent : charge 624 = 2288 ∧ allowance = 2288 ∧
    charge 625 = 2289 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 416 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
