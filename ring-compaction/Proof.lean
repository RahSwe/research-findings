import Std
namespace Boundary
-- x measures scratch KiB per stream. Both sides use KiB.
def charge (x : Nat) : Nat := x+39*2048
def allowance : Nat := 39*4096

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 79872 := by
  unfold charge allowance
  omega

theorem adjacent : charge 79872 = 159744 ∧ allowance = 159744 ∧
    charge 79873 = 159745 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 65349 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
