# Sharing a frozen prefix across snapshots

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 958,464 (additional overhead in KiB). Adding 10% to the modeled charge lowers the ceiling to 803,560.

## Practical example in plain language

Four reviewers asking about the same report could share one saved copy of the reading work while keeping their own questions private. For four summaries of one report, test immutable prefix blocks with private suffixes. Verify token identity and isolation, then compare the extra storage with the sharing allowance.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Four branches share 24576 tokens before 8192 private tokens each. Factor the common full-attention history out once. Keep four independent sliding tails and logits on both sides. Charge all new indexing and materialization overhead to x.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote additional overhead in KiB, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`13*24576+4*13*8192+x <= 4*13*32768`

## Boundary certificate

At 958,464, the charge is 1,703,936 against 1,703,936, leaving 0. At 958,465 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
