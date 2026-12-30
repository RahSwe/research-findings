# Sampling stride

For N ≥ 5, equally weighted adjacent products have risk 48/N² at stride one, 20/N + 10/N² at stride two and 26/N for any stride ≥ 6. A fixed number of products can cover different degree ranges.

## [Lean proof](Proof.lean)

The proof compares all three sampling risks after multiplying by the common denominator N². Run `sh verify.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `Recovery.threeStrides` in the proof sources.

[Bridge.lean](../lean/Bridge.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
