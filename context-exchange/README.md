# Trading unused context for a fifth stream

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 22,755 (context tokens). Adding 10% to the modeled charge lowers the ceiling to 19,569.

## Practical example in plain language

A service answering short questions could help a fifth person at once by reducing how much text each conversation can hold. A long report would still need the larger setting. Route short form-filling chats to a pool capped at 20480 total tokens. A fifth slot then fits below the old target peak. Count the requested output in that cap and keep long documents in a separate queue.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Hold the last sequential resize peak fixed at the four-stream, 32768-token baseline. Five equally sized streams require four old and five new slots. Every slot retains the same sliding ring.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote context tokens, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`9*(13*x+159744) <= 7*585728`

## Boundary certificate

At 22,755, the charge is 4,100,031 against 4,100,096, leaving 65. At 22,756 it exceeds the limit by 52. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
