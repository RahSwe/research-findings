# Eight saved conversations in four GiB

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 34,122 (prefix tokens). Adding 10% to the modeled charge lowers the ceiling to 30,456.

## Practical example in plain language

A legal assistant could save its progress on eight files so users can return without rereading them. The file lengths determine whether all eight saved states fit. Size a prompt cache for eight long document sessions without relying on compression. Check actual retained bytes and account for cache bookkeeping before promising a hit rate.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 2,048.](Figure.png)

Derived from the pinned TensorFold source and the stated Glimmer profile. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

For x at least 2048, reserve eight equal target snapshots. Each holds 13 KiB per full-history token, 78 MiB of sliding history, chunk tags and offsets, and 202048 float logits. Apply the raw upper bound without assistant state.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot. A target chunk holds 65536 BF16 elements or 256 tokens per K or V array. Each chunk adds a tag and eight offset bytes, plus a final eight bytes per nonempty snapshot.

## Decision rule

Let x denote prefix tokens, starting at 2048. Compare the following quantities in bytes. The double slash means integer division rounded down.

`8*(13312*x+81788928+9*(26*((x+255)//256)+624)+8+808192) <= 4294967296`

## Boundary certificate

At 34,122, the charge is 4,294,929,312 against 4,294,967,296, leaving 37,984. At 34,123 it exceeds the limit by 68,512. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
