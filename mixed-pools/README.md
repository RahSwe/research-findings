# When two context pools pay for themselves

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 624 (extra shared cost in MiB). Adding 10% to the modeled charge lowers the ceiling to 416.

## Practical example in plain language

A short-question lane can waste memory if it needs its own copy of the model. This calculation tells an operator how much duplication would erase the benefit. Before starting a second process for small prompts, measure duplicated allocations. If they exceed the saving, test a shared-weight implementation with separate slot classes instead.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Two 8192-token slots and two 32768-token slots replace four long slots. Charge the split all extra fixed memory, including any duplicated weights. Compare steady target storage plus that surcharge.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote extra shared cost in MiB, starting at 1. Compare the following quantities in MiB. The double slash means integer division rounded down.

`x+2*260+2*572 <= 4*572`

## Boundary certificate

At 624, the charge is 2,288 against 2,288, leaving 0. At 625 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
