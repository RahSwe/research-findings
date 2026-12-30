# When a cache hit justifies a longer queue

RahSwe · Serving economics · AI-assisted, unrefereed research note

The largest value that fits is 260 (extra queue milliseconds). Adding 10% to the modeled charge lowers the ceiling to 230.

## Practical example in plain language

A machine that remembers a document may have a long queue. A less busy machine may finish sooner even if it must read the document again. For a repeated system prompt, compare worker queue estimates before following cache affinity. Fall back to the cold worker when the saved prefill cannot cover the delay.

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

![The bars show the largest admissible value as the left side of the inequality increases. The fifth row tests a 10% surcharge. The minimum tested input is 1.](Figure.png)

A hypothetical design or cost model for planning experiments. This calculation does not measure throughput or guarantee safe runtime admission.

## Model

Sending a request to a warm worker adds a routing cost of 18 milliseconds and restore cost of 42. A local cold prefill costs 320. Assume identical generation and no overlap.

## Inputs and units

Treat the stated rates as illustrative inputs. Measure both sides over the same time interval and use the same workload, hardware and output policy. The integer threshold applies after common costs cancel.

## Decision rule

Let x denote extra queue milliseconds, starting at 1. Compare the following quantities in milliseconds. The double slash means integer division rounded down.

`x+18+42 <= 320`

## Boundary certificate

At 260, the charge is 320 against 320, leaving 0. At 261 it exceeds the limit by 1. Lean proves the cutoff for every natural x and checks the 10% test by multiplying the charge by 11 and the limit by 10. The other bars come from Python binary search. The stress test is a sensitivity calculation, not an observed error rate.

## Background and verification

[Serving background   /   arXiv 2401.09670](https://arxiv.org/abs/2401.09670)

Run `python3 check.py` and `lean Proof.lean` in this directory using Python 3.12 and Lean 4.34.0. Priority is open. [Research index and licenses](../README.md)
