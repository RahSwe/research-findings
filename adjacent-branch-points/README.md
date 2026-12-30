# Equal cut sizes can hide a direct hub link

RahSwe · Unrefereed research note · Branching networks

## Practical example in plain language

A grid planner can flag directly connected high-degree junctions before scheduling maintenance. Counting the customers on each side of a cut can miss that dependence.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A rule that flags direct links between branch points will flag only B. A report listing how many sites each single cut isolates cannot tell whether two busy junctions are immediate neighbors.

![Hub links — A 0, B 1. Each edge has unit length. The numbers identify vertices and carry no weights.](Figure.png)

Each edge has unit length. The numbers identify vertices and carry no weights.

## Result

With 9 vertices, the two examples agree on every listed measurement. The outcome is 0 for A and 1 for B. The gap of 1 is the largest found at this size. The 47 configurations at this size form 43 groups with identical summaries. Exactly 3 groups contain conflicting outcomes. The 47 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted vertex degrees
- Sorted sizes of the smaller side after each single-edge cut

## Hub links

Call a vertex a hub when its degree is at least three. Count edges with a hub at each end.

In A the hubs are vertices 2 and 4, separated by vertex 3. In B they are 3 and 4 and share an edge. Both trees have the same multiset of smaller component sizes after removing each edge.

## Inputs and search

    A   0, 0, 1, 2, 3, 4, 4, 2, 2
    B   0, 0, 1, 2, 3, 4, 4, 4, 3

Enumerate unlabeled trees from two vertices up. Encode a root by parentheses around its sorted child codes. Generate all multisets of smaller rooted trees whose sizes sum to n−1. Keep only the least code over all possible roots. Rooted codes agree exactly for isomorphic rooted trees, by induction on the child subtrees.

The list gives the parent of each vertex in number order. The first zero marks the root. The path length between two vertices equals the number of vertices belonging to exactly one of their ancestor lists, including themselves.

| Size | Cases | Summary groups | Groups with different outcomes | Largest gap |
|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 0 | 0 |
| 3 | 1 | 1 | 0 | 0 |
| 4 | 2 | 2 | 0 | 0 |
| 5 | 3 | 3 | 0 | 0 |
| 6 | 6 | 6 | 0 | 0 |
| 7 | 11 | 11 | 0 | 0 |
| 8 | 23 | 23 | 0 | 0 |
| 9 | 47 | 43 | 3 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the diameter. Its values are 5 for A and 5 for B. At size 9, adding this measurement resolves 1 of the 3 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[Tree edge division vectors](https://match.pmf.kg.ac.rs/electronic_versions/Match89/n2/match89n2_343-370.pdf) provides background. The cut-size statistic is the edge division vector in histogram form. The question concerns the adjacency of branching vertices. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
