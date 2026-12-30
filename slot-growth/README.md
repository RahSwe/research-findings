# The fourth slot can cost seven

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 33,803 (context tokens). Adding 10% to the modeled charge lowers the ceiling to 29,613.

## Practical example in plain language

A chatbot can run out of memory just as a fourth person joins. While making space, it briefly holds both the old and new copies of its conversation memory. Before raising context on a chat server, check the last resize. At 32768 tokens the steady buffers use 2288 MiB but the transition needs 4004 MiB. Test a cold ramp through all four slots.

[Offline planner](planner.py) · [Test plan](Trial.md)

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A four-stream server grows from three occupied slots. TensorFold allocates all four replacement slots before dropping the old three. Compare the resulting peak with a dedicated 4 GiB target KV allowance.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot.

## Decision rule

Let x denote context tokens, starting at 1. Compare the following quantities in KiB. The double slash means integer division rounded down.

`7*(13*x+159744) <= 4194304`

## Boundary certificate

At 33,803, the charge is 4,194,281 against 4,194,304, leaving 23. At 33,804 it exceeds the limit by 68. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## General result

For n slots and a budget B in KiB, divide B by 2n minus one and round down to get the largest slot allowance. Lean proves every earlier ramp step fits when the last one does. The planner also reports steady payload and separate cache reservations.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
