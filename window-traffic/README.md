# When full attention overtakes local attention

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 6,144 (history tokens). Adding 10% to the modeled charge lowers the ceiling to 5,585.

## Practical example in plain language

For a long chat, the parts of the model that revisit the entire conversation eventually read more data than all the parts looking at recent words. For a long-context assistant, profile the full layers first once their ideal KV traffic dominates. Test kernel changes at both 4096 and 32768 tokens to separate the two regimes.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 2,048.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

For a decode step with at least 2048 visible tokens, count one read of each visible KV row per layer. Compare full layers with saturated sliding layers. Ignore repeated reads, weights and intermediate tensors.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote history tokens, starting at 2048. Compare the following quantities in KiB. The double slash means integer division rounded down.

`13*x <= 39*2048`

## Boundary certificate

At 6,144, the charge is 79,872 against 79,872, leaving 0. At 6,145 it exceeds the limit by 13. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2205.14135](https://arxiv.org/abs/2205.14135)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
