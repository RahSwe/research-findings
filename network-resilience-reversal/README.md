# A change in the failure pattern reverses the preferred network

RahSwe · 30 December 2026 · Unrefereed

## Practical example in plain language

A network planner can compare layouts when surviving sites are spread across rows or clustered in two rows. Choosing a layout from the survival probability of each site alone can favor the wrong network.

## Study materials

[Paper (PDF)](Paper.pdf) · [Lean certificate](Proof.lean) · [Python calculation](check.py) · [Results](results.txt)

![Connected survivor sets out of all possible sets under each failure pattern. Changing the pattern reverses the better network.](Figure.png)

*Connected survivor sets out of all possible sets under each failure pattern. Changing the pattern reverses the better network.*

Compare two classical graphs on the same 4 by 4 site grid. The rook graph joins distinct sites in a common row or column. The Shrikhande graph joins differences ±(1,0), ±(0,1), ±(1,1) modulo four. They both have degree six, and every distinct pair has two common neighbors. Hence A² = 4I + 2J, where J is all ones. The constant vector has eigenvalue six and the other eigenvalues are ±2, with multiplicities fixed by the zero trace. The two adjacency spectra agree.

Suppose four sites remain operational. Call the system functional if those sites induce a connected subgraph. Choose the survivor set uniformly within either of two scenarios. Both give every site the same marginal survival probability, one quarter.

| Survivor pattern | Total | Rook connected | Shrikhande connected |
|---|---:|---:|---:|
| One site per row | 256 | 4 | 104 |
| Two sites in each of two selected rows | 216 | 180 | 96 |

With probability p choose the first scenario and otherwise the second. The Shrikhande advantage in connection probability equals

    (100/256)p − (84/216)(1−p) = (449p−224)/576.

It wins above p = 224/449, the rook wins below, and they tie at the threshold. This comparison fixes a row layout. Relabeling the physical failure domains can change the conclusion.

## Independent failures

With independent survival probability z per node, [check.py](check.py) enumerates the 65,535 nonempty survivor sets. At survivor counts 4, 5, 6, 7 and 8 the excess numbers of connected sets for Shrikhande are respectively 48, 192, 304, 96 and 12. All other differences vanish. Weight each by z^k (1−z)^(16−k). This gives a strict Shrikhande advantage at every interior z. Matching the one-site survival probabilities alone is therefore insufficient to recommend a topology.

[Proof.lean](Proof.lean) checks the adjacency masks for symmetry, common-neighbor counts and degree, then checks the four-survivor counts by three rounds of reachability and verifies the threshold identity after clearing denominators. [check.py](check.py) regenerates the graphs from their coordinate definitions and checks both experiments. The independent-survival enumeration is Python only.

The [cospectral pair](https://mathworld.wolfram.com/ShrikhandeGraph.html) and [node reliability polynomial](https://arxiv.org/abs/1703.10573) are established. The candidate result is the explicit reversal under row-correlated survival.

## Reproduction and credits

From this directory, run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.9 or later and assertions enabled.

RahSwe requested the study. OpenAI Codex developed the construction, wrote the checks and drafted the paper. Priority remains open. The text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and the code under [Apache 2.0](../LICENSE).
