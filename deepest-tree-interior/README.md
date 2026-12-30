# The leaf map can hide a deeper interior

RahSwe · Unrefereed research note · Branching networks

## Practical example in plain language

A maintenance crew can measure the longest distance from an interior junction to a terminal before placing emergency equipment. Terminal data alone may hide an isolated spot.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

If a signal starts at every terminal of a branched line and traverses one link per tick, the final arrival time differs. Unlabeled terminal distances omit where the junctions sit.

![Depth from leaves — A 2, B 3. Each edge has unit length. The numbers identify vertices and carry no weights.](Figure.png)

Each edge has unit length. The numbers identify vertices and carry no weights.

## Result

With 11 vertices, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 235 configurations at this size form 232 groups with identical summaries. Only one group contains conflicting outcomes. The 200 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted vertex degrees
- Sorted distances between all pairs of leaves

## Depth from leaves

For each vertex find its distance to the nearest degree-one vertex. Report the largest of these distances.

In A the nearest-leaf distances in vertex order are 0, 1, 2, 1, 2, 1, 0, 2, 1, 0, 0. In B vertex 3 is three edges from its closest leaf. Two rounds of simultaneous expansion from every leaf cover A but leave this vertex of B unreached.

## Inputs and search

    A   0, 0, 1, 2, 3, 4, 5, 3, 7, 8, 3
    B   0, 0, 1, 2, 3, 4, 5, 4, 7, 4, 9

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
| 9 | 47 | 47 | 0 | 0 |
| 10 | 106 | 106 | 0 | 0 |
| 11 | 235 | 232 | 1 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the largest number of leaf neighbors at a vertex. Its values are 1 for A and 1 for B. The only conflicting group at this size remains unresolved. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[On Graphs with Same Distance Distribution](https://content.scirp.org/pdf/am_2017061916082409.pdf) provides background. Distance distributions can coincide across graphs. This study asks which named decision remains ambiguous on trees under the listed constraints. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
