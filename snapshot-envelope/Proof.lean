import Std
namespace Boundary
-- x measures prefix tokens. Both sides use bytes.
def charge (x : Nat) : Nat := 8*(13312*x+81788928+9*(26*((x+255)/256)+624)+8+808192)
def allowance : Nat := 4294967296

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 34122 := by
  unfold charge allowance
  omega

theorem adjacent : charge 34122 = 4294929312 ∧ allowance = 4294967296 ∧
    charge 34123 = 4295035808 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 2048 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 30456 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
