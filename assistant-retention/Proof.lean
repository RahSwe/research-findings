import Std
namespace Boundary
-- x measures assistant layers. Both sides use bytes.
def charge (x : Nat) : Nat := 9*(13312*28672+81788928+9*(26*112+624)+8+808192+x*2048*4096)
def allowance : Nat := 4294967296

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 1 := by
  unfold charge allowance
  omega

theorem adjacent : charge 1 = 4254293016 ∧ allowance = 4294967296 ∧
    charge 2 = 4329790488 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 0 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
