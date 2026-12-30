import Std
namespace Boundary
-- x measures context tokens. Both sides use KiB.
def charge (x : Nat) : Nat := 7*(13*x+159744)
def allowance : Nat := 4194304

theorem cutoff (x : Nat) : charge x ≤ allowance ↔ x ≤ 33803 := by
  unfold charge allowance
  omega

theorem adjacent : charge 33803 = 4194281 ∧ allowance = 4194304 ∧
    charge 33804 = 4194372 := by decide +kernel
#print axioms cutoff
#print axioms adjacent
end Boundary

namespace Ramp
-- Measure context in tokens and target KV payload in KiB.
def slot (c : Nat) := 13*c+159744
def peak (n c : Nat) := (2*n-1)*slot c

theorem frontier (n c budget : Nat) (hn : 1 ≤ n) :
    peak n c ≤ budget ↔ c*13+159744 ≤ budget / (2*n-1) := by
  rw [Nat.le_div_iff_mul_le (by omega : 0 < 2*n-1)]
  unfold peak slot
  rw [Nat.mul_comm c, Nat.mul_comm (13*c+159744)]

theorem exchange (c : Nat) : peak 5 c ≤ peak 4 32768 ↔ c ≤ 22755 := by
  unfold peak slot
  omega

theorem all_steps (n c i : Nat) (h : i ≤ n) : peak i c ≤ peak n c := by
  exact Nat.mul_le_mul_right _ (by omega : 2*i-1 ≤ 2*n-1)
#print axioms frontier
#print axioms exchange
#print axioms all_steps
end Ramp
-- Stress test on the stated inequality after common costs cancel.
namespace Boundary
theorem reserve (x : Nat) (h : 1 ≤ x) :
    11 * charge x ≤ 10 * allowance ↔ x ≤ 29613 := by
  unfold charge allowance
  omega
#print axioms reserve
end Boundary
