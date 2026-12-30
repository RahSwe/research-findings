# A two-step burst keeps a queue busy longer

RahSwe · Unrefereed research note · Systems with memory

## Practical example in plain language

A help desk can replay arrivals through the staffing schedule and add up how many tickets wait each minute. This catches bursts that leave customers waiting longer.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

The same transition counts and lag products can conceal two additional item-slots of waiting. The calculation ends at the last observation and excludes any later draining period.

![Backlog area — A 4, B 6. Each column is a reading of zero, one or two. Read left to right with no wraparound.](Figure.png)

Each column is a reading of zero, one or two. Read left to right with no wraparound.

## Result

With 5 slots, the two examples agree on every listed measurement. The outcome is 4 for A and 6 for B. The gap of 2 is the largest found at this size. The 243 configurations at this size form 237 groups with identical summaries. Exactly 3 groups contain conflicting outcomes. The 81 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- First and last values
- Counts of all ordered adjacent pairs
- Sums of products at every lag without wraparound
- First two readings

## Backlog area

Start empty. Add the arrivals in each slot, serve one if possible and record the remaining backlog. Add these end-of-slot counts.

A produces backlogs 0, 1, 0, 1, 2 and B produces 0, 1, 2, 1, 2. Both finish at two. In A the early empty slot clears the line. In B it arrives after the queue has already reached two.

## Inputs and search

    A   0, 2, 0, 2, 2
    B   0, 2, 2, 0, 2

Enumerate every length-n string over zero, one and two, starting at four slots. Each observed pair or triple is counted with multiplicity, including overlapping occurrences. A lag product at distance d sums x[i] times x[i+d] over valid indices.

The initial state is reset before each run. Counts of pairs and triples classify each type of ordered block separately. These measurements do not identify which occurrence of a block came first.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 4 | 81 | 81 | 0 | 0 |
| 5 | 243 | 237 | 3 | 2 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the maximum post-service backlog. Its values are 2 for A and 2 for B. At size 5, adding this measurement resolves 0 of the 3 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Surrogate data tests for nonlinearity](https://arxiv.org/abs/nlin/0110025) provides background. The related question is what a time series can retain under constraints on selected statistics. Here both sequences and their responses are deterministic. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
