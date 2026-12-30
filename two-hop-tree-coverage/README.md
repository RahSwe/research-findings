# One relay can reach an extra site

RahSwe · Unrefereed research note · Branching networks

## Practical example in plain language

A wireless installer can count sites reachable within two hops from each relay location. Checking the actual map may reveal a placement that reaches one more site.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A relay with a strict two-link range can cover eight sites only in B. Even the full distribution of farthest-site distances misses the best short-range location.

![Best coverage — A 7, B 8. Each edge has unit length. The numbers identify vertices and carry no weights.](Figure.png)

Each edge has unit length. The numbers identify vertices and carry no weights.

## Result

With 11 vertices, the two examples agree on every listed measurement. The outcome is 7 for A and 8 for B. The gap of 1 is the largest found at this size. The 235 configurations at this size form 232 groups with identical summaries. Only one group contains conflicting outcomes. The 200 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted vertex degrees
- Sorted distances for all unordered vertex pairs
- Sorted farthest distances from each vertex

## Best coverage

Choose one vertex and count all vertices at distance at most two, including the chosen vertex. Maximize over the possible relay locations.

The counts in vertex order are 3, 4, 6, 7, 7, 6, 5, 3, 4, 5, 3 in A and 3, 4, 5, 6, 8, 6, 4, 3, 6, 4, 4 in B. In a tree this count equals one plus the sum of the degrees of the neighbors. Distinct second-step branches cannot meet.

## Inputs and search

    A   0, 0, 1, 2, 3, 4, 5, 6, 5, 3, 9
    B   0, 0, 1, 2, 3, 4, 5, 6, 4, 8, 8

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

We also tested the number of adjacent pairs of branching vertices. Its values are 0 for A and 1 for B. This separates the only conflicting group at this size. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[On Graphs with Same Distance Distribution](https://content.scirp.org/pdf/am_2017061916082409.pdf) provides background. Distance distributions can coincide across graphs. This study asks which named decision remains ambiguous on trees under the listed constraints. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
