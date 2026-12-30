# Limiting redundant attention tile reads

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 256 (tile overlap rows). Adding 10% to the modeled charge lowers the ceiling to 46.

## Practical example in plain language

A program reading a long document in sections can waste time fetching the same text along each boundary. Count the repeated reads. When vectorizing an attention loader, compare overlap against the budget before choosing a halo. Mask duplicate keys in the score computation and test boundary positions.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Divide 32768 keys into sixteen 2048-row tiles. In a proposed fixed-width loader every tile fetches x additional rows, including padded edge reads. Permit two extra tiles worth of traffic.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote tile overlap rows, starting at 1. Compare the following quantities in rows. The double slash means integer division rounded down.

`16*(2048+x) <= 18*2048`

## Boundary certificate

At 256, the charge is 36,864 against 36,864, leaving 0. At 257 it exceeds the limit by 16. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2205.14135](https://arxiv.org/abs/2205.14135)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
