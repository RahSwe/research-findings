# Do four more draft positions repay verification?

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 787 (extra round microseconds). With a 10% surcharge no value in the stated domain fits.

## Practical example in plain language

Longer guesses can produce more useful words per turn and still slow down the answer. Count how many extra words survive checking. Compare two supported draft lengths on the same prompts. Count rejected positions in timing and accept the longer block only when its extra cost fits the measured yield.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Across equal numbers of rounds an extended draft emits 435 tokens versus 400. The short round costs 9000 microseconds. Cross multiply time per committed token to avoid rounding.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote extra round microseconds, starting at 1. Compare the following quantities in scaled microseconds. The double slash means integer division rounded down.

`400*(9000+x) <= 435*9000`

## Boundary certificate

At 787, the charge is 3,914,800 against 3,915,000, leaving 200. At 788 it exceeds the limit by 200. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2211.17192](https://arxiv.org/abs/2211.17192)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
