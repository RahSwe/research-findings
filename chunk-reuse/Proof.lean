import Std
namespace Boundary
-- x measures changed suffix tokens. Both sides use tokens.
def charge (x : Nat) : Nat := 256*((x+255)/256)
def allowance : Nat := 8192

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 8192 := by
  unfold charge allowance
  omega

theorem adjacent : charge 8192 = 8192 ∧ allowance = 8192 ∧
    charge 8193 = 8448 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 7424 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
