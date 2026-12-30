# How much history to copy during a ramp

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 14,598 (tokens per occupied slot). Adding 10% to the modeled charge lowers the ceiling to 12,154.

## Practical example in plain language

Opening new chat lanes late in a conversation can mean moving the same long history several times. Opening them early could reduce those copies. For an inference service with scheduled peaks, warm the slots with short prompts before real histories accumulate. Compare copied bytes and startup latency with an on-demand ramp.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

At successive resizes one, two and three nonempty streams each have x live tokens. The full layers copy those tokens, while the sliding layers copy entire rings. Limit total copied payload to 2 GiB. Assume positive x at most 32768.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote tokens per occupied slot, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`6*(13*x+159744) <= 2097152`

## Boundary certificate

At 14,598, the charge is 2,097,108 against 2,097,152, leaving 44. At 14,599 it exceeds the limit by 34. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
