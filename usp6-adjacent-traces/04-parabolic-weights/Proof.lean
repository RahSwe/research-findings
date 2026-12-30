import Bridge

open Recovery
namespace Findings
/-- The risk is V divided by the square of the total mass.
    Keep integer arithmetic by clearing denominators. -/
theorem parabolicRisk (N : Nat) (n : Int) (hN : 5 ≤ N) (hn : 9 ≤ n) :
    let w := pad N (parabola N)
    let V := variance w N n 1 (N+5)
    let x := (N:Int)+1
    6 * sum w N = (N:Int)*x*(x+1) ∧
    30 * V = 700*x^3 - 2460*x^2 - 700*x + 10380 ∧
    (N:Int)^3 * V ≤ 840 * (sum w N)^2 := by
  refine ⟨?_, upper N n hn hN, finiteUpper N n hn hN⟩
  have same : (N:Int)+1+1 = (N:Int)+2 := by omega
  simpa only [same] using weightSum N

#print axioms parabolicRisk
end Findings
