import Std
namespace Boundary
-- x measures tile overlap rows. Both sides use rows.
def charge (x : Nat) : Nat := 16*(2048+x)
def allowance : Nat := 18*2048

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 256 := by
  unfold charge allowance
  omega

theorem adjacent : charge 256 = 36864 ∧ allowance = 36864 ∧
    charge 257 = 36880 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 46 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
