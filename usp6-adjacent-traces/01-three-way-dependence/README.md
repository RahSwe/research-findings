# Three-way dependence

For n ≥ 9, T(1), T(n) and T(n+1) are centered and pairwise uncorrelated, but their triple product has mean 1. This gives a unit coefficient for regressing the adjacent product on T(1).

## [Lean proof](Proof.lean)

The proof combines the three zero means, three zero pair moments and the unit triple moment in the signed-shift model. Run `sh verify.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Stable.dependence` in the proof sources.

[Stability.lean](../lean/Stability.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
