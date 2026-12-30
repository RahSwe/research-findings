# Reserving assistant history at cache admission

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 1 (assistant layers). With a 10% surcharge no value in the stated domain fits.

## Practical example in plain language

A smaller helper model guesses the next words to speed up writing. Saving its progress too can leave room for fewer returning customers. Compare target-only cache sizing with a five-layer assistant before switching on drafting. If nine reservations fail, lower the count or shorten prefixes. Dropping assistant state requires a valid rebuild path.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Nine 28672-token snapshots share 4 GiB. Add x assistant layers with eight KV heads of width 128, BF16 keys and values and a 2048-token retained window. Treat layer count as a configuration parameter.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot. A target chunk holds 65536 BF16 elements or 256 tokens per K or V array. Each chunk adds a tag and eight offset bytes, plus a final eight bytes per nonempty snapshot.

## Decision rule

Let x denote assistant layers, starting at 1. Compare the following quantities in bytes. The double slash means integer division rounded down.

`9*(13312*28672+81788928+9*(26*112+624)+8+808192+x*2048*4096) <= 4294967296`

## Boundary certificate

At 1, the charge is 4,254,293,016 against 4,294,967,296, leaving 40,674,280. At 2 it exceeds the limit by 34,823,192. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
