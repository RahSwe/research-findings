import Corrected
import Mixed

open MeasureTheory Matrix OMA.S_oeis_a138540 OMA.USp
namespace Findings

/-- The corrected table holds through degree 35. Its sixth moment rules out 14. -/
theorem traceTable [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
    [μ.IsHaarMeasure] [IsProbabilityMeasure μ] :
    (∀ n : Fin 36, (∫ A, (mat A).trace ^ n.val ∂μ) = (corrected.getD n.val 0 : ℂ)) ∧
    (∫ A, (mat A).trace ^ 6 ∂μ) = 15 ∧ (∫ A, (mat A).trace ^ 6 ∂μ) ≠ 14 := by
  refine ⟨fun n => correctedMoments μ n.val n.isLt, ?_, sixth_ne_fourteen μ⟩
  rw [correctedMoments μ 6 (by decide)]
  norm_num [corrected]

/-- Adjacent power traces are a different observable from powers of the trace. -/
theorem adjacentProduct [MeasurableSpace USp6] [BorelSpace USp6] (μ : Measure USp6)
    [μ.IsHaarMeasure] [IsProbabilityMeasure μ] (n : ℕ) :
    (∫ A : USp6, trace (mat A ^ n) * trace (mat A ^ (n+1)) ∂μ) =
      (Jf (mixedP [n,n+1]) : ℂ) := by
  simpa only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
    using mixedHaar μ [n,n+1]

#print axioms traceTable
#print axioms adjacentProduct
end Findings
