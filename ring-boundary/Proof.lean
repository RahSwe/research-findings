import Std
namespace Boundary
-- x measures batch rows. Both sides use rows.
def charge (x : Nat) : Nat := 2048+x
def allowance : Nat := 4096

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 2048 := by
  unfold charge allowance
  omega

theorem adjacent : charge 2048 = 4096 ∧ allowance = 4096 ∧
    charge 2049 = 4097 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 1675 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
