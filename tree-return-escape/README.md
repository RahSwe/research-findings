# Identical return histories can hide a threefold exit gap

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

A lab tracking particles in branching channels can add an exit detector alongside the return sensor. Identical return readings can hide a threefold difference in early escape.

## Study materials

[Paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

## A return sensor can miss a nearby exit

Imagine a particle moving randomly through a branching network. Monitoring how often it returns to its starting point cannot tell these two locations apart. For early contact with a boundary, a detector at an exit can reveal information the return sensor misses.

![The two starting sites are colored. Open circles are leaves. A walk chooses uniformly at each junction.](Figure.png)

*The two starting sites are colored. Open circles are leaves. A walk chooses uniformly at each junction.*

## Result

Two vertices in one tree have exactly the same probability of return at every time. Yet a walker starting at one is three times as likely to hit a leaf in the first two steps. The discrepancy persists at arbitrarily large distances.

## The tree and the walk

Take the path 6–3–2–1–0–7–8–9–10. Add edges from 3 to 4 and 5, from 0 to 13 and 11, and from 11 to 12. This gives fourteen vertices and thirteen edges. At each step choose uniformly among the current neighbors. Compare starts 2 and 7, each of degree two.

Neither start is adjacent to a leaf. From 2, the only way to reach a leaf in two steps is to go to 3 and then choose one of three leaf neighbors. This has probability (1/2)(3/4) = 3/8. From 7, go to 0 and choose its sole leaf neighbor, with probability (1/2)(1/4) = 1/8.

## Why the return probabilities agree forever

Let P be the transition matrix. The return probability at time t for start i is the diagonal entry of P to power t at i. Multiply P by four to obtain an integer matrix M. The degrees divide four. The two diagonal sequences of powers of M agree from time zero through thirteen by exact computation.

By Cayley–Hamilton the characteristic polynomial of M gives a common monic recurrence of order fourteen for every entry of its powers. The difference sequence has fourteen initial zeros, hence vanishes forever. Dividing by four to power t proves the claim. The first-return laws also agree by conditioning on the time of the first return.

## Moving the boundary farther away

Replace every edge by a path of length r ≥ 1. Observe the walk only when it reaches an original vertex different from the last recorded one. The recorded chain is the original walk. Each attempt chooses an incident edge uniformly and follows a one-dimensional walk until it returns or crosses. The duration law to a successful crossing is independent of the vertex and the chosen exit, by symmetry of the identical arms.

At any original vertex the probabilities of being back there after each possible delay before the next crossing are likewise universal. Summing over the number of completed crossings therefore preserves equality of the return histories. Reaching a leaf at the earliest time 2r requires two straight crossings. Both exit probabilities acquire the same factor 2^(−2r+2), preserving the ratio.

## Verification

Lean checks the transition data, fourteen initial return terms and the two-step leaf probabilities. The recurrence and subdivision arguments are written. Python also compares 28 return terms using exact fractions.

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.10 or later and assertions enabled. Both use only standard libraries.

## Related work

[Cospectrality and walk equivalence](https://arxiv.org/abs/2007.07609). The underlying matrix idea is established. This example compares returns and boundary encounters for a degree-normalized walk on the same tree.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. These are mathematical models without experimental validation. Priority remains open. Text and figures are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), code under [Apache 2.0](../LICENSE).
