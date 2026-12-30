# How many terminals depend on one junction?

RahSwe · Unrefereed research note · Branching networks

## Practical example in plain language

A telecom planner can count endpoints attached to each junction before allocating spare ports. A network summary can overlook several endpoints concentrated at one site.

## Study materials

[Illustrated paper](Paper.pdf) · [Lean proof](Proof.lean) · [Exhaustive search](check.py) · [Search results](results.txt)

A junction serving three terminals needs more direct connections than one serving two. Even knowing the distribution of farthest distances and all single-edge split sizes does not settle this local requirement.

![Peak terminal count — A 2, B 3. Each edge has unit length. The numbers identify vertices and carry no weights.](Figure.png)

Each edge has unit length. The numbers identify vertices and carry no weights.

## Result

With 12 vertices, the two examples agree on every listed measurement. The outcome is 2 for A and 3 for B. The gap of 1 is the largest found at this size. The 551 configurations at this size form 540 groups with identical summaries. Exactly 3 groups contain conflicting outcomes. The 435 smaller configurations in the stated range produced no qualifying pair.

The following measurements agree in both cases.

- Sorted vertex degrees
- Sorted farthest distances from each vertex
- Sorted sizes of the smaller side after each single-edge cut

## Peak terminal count

At every vertex count its neighbors of degree one. Take the largest count over all vertices.

A has two terminal neighbors at each of vertices 2 and 4 and no larger group. B has three at vertex 3. The cut histogram records exactly the same number of singleton losses but omits their attachment points.

## Inputs and search

    A   0, 0, 1, 2, 3, 4, 4, 3, 2, 8, 2, 2
    B   0, 0, 1, 2, 3, 4, 4, 3, 3, 3, 2, 10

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
| 11 | 235 | 232 | 0 | 0 |
| 12 | 551 | 540 | 3 | 1 |

The script groups configurations by the complete listed summary. It compares eligible pairs within each group, stops at the first size with a difference and returns a pair attaining the largest absolute gap at that size.

## Would one more measurement help?

We also tested the number of pairs of leaves at distance two. Its values are 2 for A and 4 for B. At size 12, adding this measurement resolves 3 of the 3 originally ambiguous groups. This is an exploratory check on the same data.

A group is resolved if no eligible pair within it still has different outcomes at equal values of the extra measurement. This test uses Python and applies only at the reported size.

## Scope and reproduction

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.12 and assertions enabled. Both use only standard libraries.

Lean checks the example inputs for matching measurements and the stated outcomes. The exhaustive size and gap results come from Python. The practical interpretation describes a mathematical model without experimental validation.

[On Graphs with Same Distance Distribution](https://content.scirp.org/pdf/am_2017061916082409.pdf) provides background. Distance distributions can coincide across graphs. This study asks which named decision remains ambiguous on trees under the listed constraints. The precise combination of constraints, example and bounded search is offered for review. Priority remains open.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. Text and figures use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and code uses [Apache 2.0](../LICENSE).
