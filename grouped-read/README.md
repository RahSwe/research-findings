# A traffic budget for grouped query heads

RahSwe · Inference kernels and scheduling · AI-assisted, unrefereed research note

The largest value that fits is 2 (reads per shared row). Adding 10% to the modeled charge lowers the ceiling to 1.

## Practical example in plain language

Several parts of a model need the same past words. Reusing one read could leave more memory bandwidth available for other chats. Profile a decode kernel that splits query heads across workgroups. Check whether reuse keeps physical reads near two passes. Cache hits can make logical reads differ from measured device traffic.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

At 32768 visible tokens a single ideal KV pass reads 505856 KiB across the target. Each KV head serves sixteen query heads. Charge x complete reads to a one GiB per-step budget.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote reads per shared row, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`x*(13*32768+39*2048) <= 1048576`

## Boundary certificate

At 2, the charge is 1,011,712 against 1,048,576, leaving 36,864. At 3 it exceeds the limit by 468,992. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2205.14135](https://arxiv.org/abs/2205.14135)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
