# Clearing a burst before the next arrival

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 66 (new tokens per second). Adding 10% to the modeled charge lowers the ceiling to 57.

## Practical example in plain language

A team can reserve enough of a busy writing service to finish outstanding replies before the next wave of work. When a nightly summarization job overlaps chat traffic, throttle its admitted output so the chat backlog can drain. Refit the service rate under long prompts.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

A queue starts with 360 remaining output tokens and receives x tokens of work each second for twelve seconds. Assume continuous service at 96 tokens per second and evenly arriving demand.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote new tokens per second, starting at 1. Compare the following quantities in tokens. The double slash means integer division rounded down.

`360+12*x <= 12*96`

## Boundary certificate

At 66, the charge is 1,152 against 1,152, leaving 0. At 67 it exceeds the limit by 12. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2403.02310](https://arxiv.org/abs/2403.02310)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
