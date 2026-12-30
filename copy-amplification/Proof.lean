import Std
namespace Boundary
-- x measures tokens per occupied slot. Both sides use KiB.
def charge (x : Nat) : Nat := 6*(13*x+159744)
def allowance : Nat := 2097152

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 14598 := by
  unfold charge allowance
  omega

theorem adjacent : charge 14598 = 2097108 ∧ allowance = 2097152 ∧
    charge 14599 = 2097186 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 12154 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
