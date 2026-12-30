# Reserving slots before the first prompt

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 6 (streams). Adding 10% to the modeled charge lowers the ceiling to 5.

## Practical example in plain language

A support desk expecting a rush could set aside memory before opening. It would avoid repeatedly moving conversations while customers wait. Prototype reservation at startup for a bursty help desk. Six streams would fit this allocation test, versus four under sequential growth. Measure idle memory and check draft buffers separately before changing admission.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Consider a proposed jump from one empty slot straight to x slots at 32768 tokens. Old and new buffers coexist. The target allowance is 4096 MiB and the backend limit is eight. Count an explicit replacement even for one.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote streams, starting at 1. Compare the following quantities in MiB. The double slash means integer division rounded down.

`572*(x+1) <= 4096`

## Boundary certificate

At 6, the charge is 4,004 against 4,096, leaving 92. At 7 it exceeds the limit by 480. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
