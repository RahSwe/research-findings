import Std
namespace Boundary
-- x measures link setup microseconds. Both sides use microseconds.
def charge (x : Nat) : Nat := x+13312
def allowance : Nat := 8*2048

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 3072 := by
  unfold charge allowance
  omega

theorem adjacent : charge 3072 = 16384 ∧ allowance = 16384 ∧
    charge 3073 = 16385 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 1582 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
