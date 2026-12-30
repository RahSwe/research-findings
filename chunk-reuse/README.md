# When to reuse complete snapshot chunks

RahSwe · Glimmer capacity and memory · AI-assisted, unrefereed research note

The largest value that fits is 8,192 (changed suffix tokens). Adding 10% to the modeled charge lowers the ceiling to 7,424.

## Practical example in plain language

If a writer changes only the final paragraph, the system could keep most of the work it did reading the earlier pages. When editing the end of a cached contract, use the first token mismatch to decide whether incremental snapshot encoding is worthwhile. Rebuild sliding history and logits separately.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A 32768-token history ends on a 256-token full-layer chunk boundary. Reuse unchanged leading chunks and rebuild the touched tail, rounded up. Require at most a quarter of full-layer chunk payload to be rebuilt.

## Inputs and units

The reference target has 13 full and 39 sliding layers. Each token per layer uses 2 KV heads times 128 elements times 2 bytes times 2 for K and V. The sliding ring rounds 2048 window rows plus 2048 batch rows to 4096. Live target storage is 13 times context plus 159744 KiB per slot. A target chunk holds 65536 BF16 elements or 256 tokens per K or V array. Each chunk adds a tag and eight offset bytes, plus a final eight bytes per nonempty snapshot.

## Decision rule

Let x denote changed suffix tokens, starting at 1. Compare the following quantities in tokens. The double slash means integer division rounded down.

`256*((x+255)//256) <= 8192`

## Boundary certificate

At 8,192, the charge is 8,192 against 8,192, leaving 0. At 8,193 it exceeds the limit by 256. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[TensorFold   /   Muse Glimmer source at 1b260a2e](https://github.com/ashhart/TensorFold/tree/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer) · [Related work   /   arXiv 2309.06180](https://arxiv.org/abs/2309.06180)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
