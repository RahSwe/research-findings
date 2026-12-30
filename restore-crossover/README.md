# Restoring a prefix versus recomputing it

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 105,216 (fixed restore microseconds). Adding 10% to the modeled charge lowers the ceiling to 87,342.

## Practical example in plain language

Downloading saved progress can take longer than reading a document again. Measure both before sending every request to storage. Time a cold restore and a fresh prefill on the same document. Use their measured rates to decide when a remote cache should be bypassed. The rates here are illustrative.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Take a 16384-token target snapshot with 212992 KiB of full-history data plus 79872 KiB sliding data. Model a rounded 91392 microsecond transfer and 12 microseconds of recomputation per token. Include all remaining restore work in x.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote fixed restore microseconds, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`x+91392 <= 16384*12`

## Boundary certificate

At 105,216, the charge is 196,608 against 196,608, leaving 0. At 105,217 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
