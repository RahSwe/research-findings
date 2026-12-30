# Reconstructing a trace from adjacent powers in USp(6)

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

A numerical researcher estimating a missing matrix trace from high powers can put more weight on the middle observations. Test the estimator on simulated Haar matrices before using it for a different distribution.

## Study materials

[Read the paper](Adjacent-traces.pdf) · [Reproduce the Lean proofs](lean/) · [Verification report](lean/Verification.txt) · [Haar checks](lean/Haar-verification.txt)

![At 100 observations, the parabolic estimator gives the middle products much more weight than the endpoints.](Figure.png)

*At 100 observations, the parabolic estimator gives the middle products much more weight than the endpoints.*

Let $U$ have Haar probability distribution on $\mathrm{USp}(6)$ and write $T_j = \mathrm{tr}(U^j)$. How accurately can we estimate $T_1$ using products $T_j T_{j+1}$ at high degrees?

For $N \ge 5$ consecutive products starting at degree $n \ge 9$, the infimum of mean squared error over deterministic real weights of sum one has leading term $840/N^3$. Parabolic weights attain this leading constant.

Each numbered directory contains a `Proof.lean` file, a summary and a data table.

## Five findings

1. [Three-way dependence](01-three-way-dependence/)
2. [Cancellation of the residual covariance](02-residual-covariance/)
3. [Sampling stride](03-sampling-stride/)
4. [Parabolic weights](04-parabolic-weights/)
5. [Optimal asymptotic constant](05-optimality/)

## Supporting calculation

[Haar integration and A138540](06-haar-and-a138540/) examines a separate question about powers of the ordinary trace. Lean verifies the 36 corrected moments through degree 35. The sixth moment is 15. The [prior disproof](https://github.com/lefttosolve2/open-math-agents/pull/255661) supplied the integration theorem adapted here.

## Scope of verification

[The complete Lean proof](lean/HaarRisk.lean) connects Haar integration to the signed determinant recurrence and computes the expected squared error. For each fixed starting degree at least nine, `optimalHaar` proves that multiplying the optimal error and the parabolic estimator’s error by N³ gives two sequences converging to 840. See the [proof guide](lean/#from-haar-integration-to-the-optimal-error) and [verification record](lean/Optimality-verification.txt).

The interpretation over primes assumes full Sato–Tate equidistribution.

See [provenance and credits](lean/README.md#attribution-and-scope) for prior work and AI assistance.
