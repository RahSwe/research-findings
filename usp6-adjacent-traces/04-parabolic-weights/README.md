# Parabolic weights

For N ≥ 5, use w(i) = 6i(N+1−i)/[N(N+1)(N+2)]. The mean squared error is bounded above by 840/N³. The exact risk is on page 2.

## [Lean proof](Proof.lean)

The proof gives the total weight, exact risk numerator and finite upper bound with denominators cleared. Run `sh verify.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Recovery.upper`, `Recovery.weightSum`, `Recovery.finiteUpper` in the proof sources.

[Bridge.lean](../lean/Bridge.lean) · [Rates.lean](../lean/Rates.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
