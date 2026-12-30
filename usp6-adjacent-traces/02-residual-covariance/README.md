# Cancellation of the residual covariance

For X(n) = T(n) T(n+1), the error X(n) − T(1) has lag coefficients 26, −9, −1, 0, −2, −1, then zero from lag 6. Their two-sided sum is zero. This concerns covariance, not independence.

## [Lean proof](Proof.lean)

The proof shows that the covariance vanishes from lag six onward and that the two-sided sum cancels. Run `sh verify.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Stable.allLags` in the proof sources.

[Stability.lean](../lean/Stability.lean) · [Moments.lean](../lean/Moments.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
