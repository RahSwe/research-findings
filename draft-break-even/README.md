# How expensive may a verification round be?

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 11,760 (round microseconds). Adding 10% to the modeled charge lowers the ceiling to 10,690.

## Practical example in plain language

A helper can propose several words at once. If checking the guesses takes longer than writing those words normally, the helper slows things down. Log committed output and total draft plus verification time for code completion. Disable drafting for a workload if repeated matched tests put it beyond break-even.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

One hundred speculative rounds emit 420 committed tokens including corrections. Baseline decode takes 2800 microseconds per token. Compare aggregate elapsed time using a common integer round cost.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote round microseconds, starting at 1. Compare the following quantities in microseconds. The double slash means integer division rounded down.

`100*x <= 420*2800`

## Boundary certificate

At 11,760, the charge is 1,176,000 against 1,176,000, leaving 0. At 11,761 it exceeds the limit by 100. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2211.17192](https://arxiv.org/abs/2211.17192)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
