# Optimal asymptotic constant

Every fixed real weight sequence of mass one on N consecutive products satisfies risk ≥ 840/[(N+5)³−(N+5)]. The upper bound from result 4 gives a limiting N³-scaled optimum of 840 by the Lean-verified squeeze argument.

## [Lean proof](Proof.lean)

The proof pairs the universal lower bound with a parabolic witness for the upper bound. The [Haar risk proof](../lean/HaarRisk.lean) connects these calculations to Haar expectation and proves both limits in `optimalHaar`. Run `sh verify.sh` for the finite certificate and `sh check-haar.sh` for the full result from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Recovery.sharpLower`, `Recovery.finiteUpper`, `Recovery.recoveryLimit` and `OMA.USp.Rows.optimalHaar` in the proof sources.

[Optimal.lean](../lean/Optimal.lean) · [Bridge.lean](../lean/Bridge.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
