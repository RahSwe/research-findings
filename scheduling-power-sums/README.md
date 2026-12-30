# Five power sums can hide a one-unit scheduling gap

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

A dispatcher can check actual job combinations before committing to a shift length. Even five matching workload summaries can hide an extra unit of required time.

## Study materials

[Paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

## Identical workload summaries can hide overtime

Imagine two machines sharing a batch of jobs that cannot be split. One batch finishes in 66 minutes. The other needs at least 67, even though its total, range and five statistical summaries match. A planner deciding whether a deadline is feasible needs more than those summaries.

![Each color block is a whole job. The dashed marker is the ideal finishing time of 66.](Figure.png)

*Each color block is a whole job. The dashed marker is the ideal finishing time of 66.*

## Result

Eight is the minimum number of jobs for which matching the smallest and largest durations and the first five power sums can leave the optimal two-machine completion time undetermined.

## Two workloads

A = 1, 2, 6, 11, 19, 24, 28, 41

B = 1, 3, 4, 14, 16, 26, 27, 41

Use two identical machines, no release times and indivisible jobs. Both lists have total 132. Their next four power sums are 3564, 113112, 3918468 and 143674152. In A the jobs 1, 24 and 41 sum to 66. In B no subset sums to 66, while 41 and 26 sum to 67. The optimal makespans are 66 and 67.

## Why fewer jobs cannot work

Remove one smallest and one largest job from both lists. With two to seven jobs at most five remain, with their count and first five power sums unchanged between the two lists. Newton’s identities determine all elementary symmetric coefficients and hence the multiset of remaining roots. A single job is fixed by its sum alone.

## Any fixed moment cutoff can fail

For an integer k ≥ 1, split the integers j from 0 to 2^(k+1)−1 by parity of the number of ones in their binary expansions. Their signed generating polynomial is the product of (1−z^(2^i)) for i from 0 through k. It has a zero of order k+1 at one. Differentiation gives matching falling-factorial sums through degree k, hence matching ordinary powers.

Replace j by 2(j+1), preserving moment equality. Let T be the common total and H = T+2. Append 1, H and H+T−3 to both lists. The endpoints now agree and the target half is H+T−1. The two large jobs must be on opposite machines. The larger one needs precisely two further units.

Only the even-parity list contains a job of duration two. The other list has a single unit job and every other available job is at least four. Thus only the first workload permits an exact split. Scaling all durations gives arbitrarily large absolute discrepancies. The construction uses 2^k+3 jobs and makes no minimality claim for general k.

## Verification

Lean enumerates all subset loads for the two batches and checks the five power sums, extrema and optima. The minimality and general construction are written proofs. Python tests the extension through degree eight.

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.10 or later and assertions enabled. Both use only standard libraries.

## Related work

[Prouhet–Tarry–Escott problem](https://mathworld.wolfram.com/Prouhet-Tarry-EscottProblem.html). Equal-power constructions are classical. The question here is whether exact balance changes with endpoints and these summaries fixed.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. These are mathematical models without experimental validation. Priority remains open. Text and figures are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), code under [Apache 2.0](../LICENSE).
