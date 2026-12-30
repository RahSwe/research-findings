# Can packing a live window repay its scratch space?

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 79,872 (scratch KiB per stream). Adding 10% to the modeled charge lowers the ceiling to 65,349.

## Practical example in plain language

When moving an active chat, only recent words may matter to some parts of the model. Packing them saves space only if the packing process itself stays small. On a cache migration path, budget temporary storage before packing a wrapped history. Require exact position recovery and compare next-token logits after wraparound. This test assumes no rollback or pending work.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A proposed migration saves the most recent 2048 sliding rows per layer in place of a full 4096-row ring. Compare staging plus packed payload with the old copy size. Full-layer bytes cancel.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote scratch KiB per stream, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`x+39*2048 <= 39*4096`

## Boundary certificate

At 79,872, the charge is 159,744 against 159,744, leaving 0. At 79,873 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
