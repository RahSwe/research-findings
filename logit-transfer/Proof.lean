import Std
namespace Boundary
-- x measures candidates per partition. Both sides use bytes.
def charge (x : Nat) : Nat := 64*x*8
def allowance : Nat := 202048*4

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 1578 := by
  unfold charge allowance
  omega

theorem adjacent : charge 1578 = 807936 ∧ allowance = 808192 ∧
    charge 1579 = 808448 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 1435 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
