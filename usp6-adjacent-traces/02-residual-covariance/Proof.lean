import Stability

open Stable
namespace Findings
/-- Covariance is even. All lags after five vanish, and the sum over
    zero and the five positive and negative lags cancels exactly. -/
theorem cancellation (n : Int) (hn : 9 ≤ n) :
    (∀ h : Int, 6 ≤ h → covariance n h = 0) ∧
    covariance n 0 + 2 * (covariance n 1 + covariance n 2 +
      covariance n 3 + covariance n 4 + covariance n 5) = 0 := by
  constructor
  · intro h hh
    rw [allLags n h hn (by omega)]
    simp [kernel, show h ≠ 0 by omega, show h ≠ 1 by omega, show h ≠ 2 by omega,
      show h ≠ 4 by omega, show h ≠ 5 by omega]
  · repeat rw [allLags _ _ hn (by decide)]
    decide +kernel

#print axioms cancellation
end Findings
