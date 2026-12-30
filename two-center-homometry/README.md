# Distance data can hide a two-center coverage gap

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

An emergency planner can test the worst distance to the closer of two service centers. Matching distance histograms can still leave a neighborhood farther from help.

## Study materials

[Paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

## Two service zones need different reach

Suppose two mobile clinics can stop anywhere along a straight road. In one town every house is within 2.5 km of a clinic. The other needs 3 km, even with identical distance statistics. Keeping the positions of the houses can matter more than collecting more averages.

![Bars show two feasible service areas of minimum common radius. Dots mark the nine houses.](Figure.png)

*Bars show two feasible service areas of minimum common radius. Dots mark the nine houses.*

## Result

Two sets of nine sites have equal multisets of pair distances, consecutive gaps and nearest-neighbor distances. Covering them with two freely placed equal-radius intervals requires radii 5/2 and 3. Diameter 12 is the smallest integer span admitting this discrepancy in an exhaustive search.

## The sites

A = 0, 1, 2, 3, 5, 7, 8, 11, 12

B = 0, 1, 2, 4, 5, 6, 9, 11, 12

The common consecutive gaps, sorted, are 1, 1, 1, 1, 1, 2, 2, 3. Eight sites in each configuration have a closest neighbor one unit away and one site has a closest neighbor two units away. The counts of pairs at distances 1 through 12 are respectively 5, 4, 4, 4, 4, 3, 3, 2, 2, 2, 2, 1. Thus even the complete distance histogram agrees.

## Computing the covering radius

Assign each point to the nearer of the two centers, breaking ties consistently to the left. On the line the resulting groups are consecutive. Each group can be covered at radius half its span by using the midpoint of its extreme sites. Both groups can be taken nonempty because splitting a group cannot increase its span.

For a cut between consecutive sites x and y, twice the required radius is therefore the larger of x and 12−y. In order from left to right these eight values are 11, 10, 9, 7, 5, 7, 8, 11 for A and 11, 10, 8, 7, 6, 6, 9, 11 for B. Taking minima proves the gap. A common dilation preserves all histogram equalities and scales the gap proportionally.

## How the span was tested

Translate the smallest integer coordinate to zero. At each diameter n from 1 to 12, fix both endpoints and enumerate all subsets of the n−1 interior sites. Group by the three sorted multisets and compare the optimum within every group. The 2,047 configurations of smaller positive diameter contain no conflicting pair. This is a finite Python search over integer sets without repetitions. The centers remain continuous.

## Verification

Lean checks all three multisets and the minimum over the eight cuts for each example. The geometric reduction is written. The minimum integer span comes from exhaustive Python enumeration.

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.10 or later and assertions enabled. Both use only standard libraries.

## Related work

[The turnpike reconstruction problem](https://mathworld.wolfram.com/TurnpikeProblem.html). Nonuniqueness of reconstruction is classical. Here the additional gap and nearest-neighbor data still leave a coverage decision unresolved.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. These are mathematical models without experimental validation. Priority remains open. Text and figures are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), code under [Apache 2.0](../LICENSE).
