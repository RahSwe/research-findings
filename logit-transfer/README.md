# Bounded candidate transfer for exact greedy selection

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 1,578 (candidates per partition). Adding 10% to the modeled charge lowers the ceiling to 1,435.

## Practical example in plain language

When a writing tool always takes the highest-scoring next word, each group can send its winner instead of sending every score. For a greedy-only client, reduce on device and return candidates. Verify ties and apply all required penalties before reduction. Full probability sampling needs a different guarantee.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Partition the vocabulary into 64 groups. Each candidate carries one float score and a 32-bit token ID. Compare a fixed candidate buffer with one full float logit row. A local maximum per partition suffices for greedy decoding under a shared tie rule.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote candidates per partition, starting at 1. Compare the following quantities in bytes. The double slash means integer division rounded down.

`64*x*8 <= 202048*4`

## Boundary certificate

At 1,578, the charge is 807,936 against 808,192, leaving 256. At 1,579 it exceeds the limit by 256. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2205.14135](https://arxiv.org/abs/2205.14135)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
