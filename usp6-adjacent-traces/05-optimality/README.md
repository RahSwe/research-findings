# Optimal asymptotic constant

Every fixed real weight sequence of mass one on N consecutive products satisfies risk ≥ 840/[(N+5)³−(N+5)]. The upper bound from result 4 gives a limiting N³-scaled optimum of 840 by the written squeeze argument.

## [Lean proof](Proof.lean)

The proof pairs the universal lower bound with a parabolic witness for the upper bound. The paper takes the limit. Run `sh verify.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Recovery.sharpLower`, `Recovery.finiteUpper` in the proof sources.

[Optimal.lean](../lean/Optimal.lean) · [Bridge.lean](../lean/Bridge.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
