# Haar integration and A138540

Supplementary verification. The sixth moment is 15. The posted challenge lists 14. The discrepancy was already reported by others. The table covers ordinary trace powers. Mixed.lean separately treats products of traces of matrix powers.

## [Lean proof](Proof.lean)

The proofs evaluate 36 ordinary trace moments, exclude 14 at degree six and specialize the mixed Haar formula to adjacent powers. Run `sh check-haar.sh` from [the shared Lean directory](../lean/) after installing the prerequisites.

See `OMA.USp.correctedTarget`, `OMA.USp.counterexample`, `OMA.USp.mixedHaar` in the proof sources.

[Corrected.lean](../lean/Corrected.lean) · [Mixed.lean](../lean/Mixed.lean) · [Weyl.lean](../lean/Weyl.lean)

[Data](data.csv) · [Research note](../Adjacent-traces.pdf) · [Reproduce the checks](../lean/)
