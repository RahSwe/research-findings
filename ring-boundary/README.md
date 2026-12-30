# The one-row batch cliff

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 2,048 (batch rows). Adding 10% to the modeled charge lowers the ceiling to 1,675.

## Practical example in plain language

Reading one more piece of a document at a time can double the space reserved for recent text. Check the boundary before enlarging the batch. When tuning a prefill kernel, compare 2048 and 2049 rows in an isolated build. The extra row can cost 624 MiB across four slots. A request chunk setting alone need not resize compiled buffers.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A 2048-token window and x scratch rows must fit a power-of-two ring. The reference build uses 2048 rows. Crossing the 4096-row limit forces 8192 rows and adds 39 times 4096 KiB per slot.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote batch rows, starting at 1. Compare the following quantities in rows. The double slash means integer division rounded down.

`2048+x <= 4096`

## Boundary certificate

At 2,048, the charge is 4,096 against 4,096, leaving 0. At 2,049 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
