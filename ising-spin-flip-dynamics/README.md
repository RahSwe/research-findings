# Equal partition functions, unequal spin-flip acceptance

RahSwe · 30 December 2026 · Unrefereed

## Practical example in plain language

A simulation team can measure accepted spin flips before choosing a sampling schedule. Two systems with the same equilibrium totals can behave differently during updates.

## Study materials

[Paper (PDF)](Paper.pdf) · [Lean certificate](Proof.lean) · [Python calculation](check.py) · [Results](results.txt)

![The two graphs give the same equilibrium counts but different average acceptance rates for proposed spin flips.](Figure.png)

*The two graphs give the same equilibrium counts but different average acceptance rates for proposed spin flips.*

Consider two undirected graphs on sites 0 through 6. Their edges are

    A   04  12  13  14  25  26  56
    B   01  04  12  14  23  36  45

Assign a binary spin to each site. Write k for the number of unlike edges and m for the number of up spins. The graphs have the same counts for every pair (m,k). Thus the full two-variable polynomial Σ y^m x^k is identical for arbitrary uniform field and coupling. This does not imply equality of every site-resolved observable.

At zero field let Z(x) be their common partition sum Σ x^k, with x = exp(−2βJ) and 0 < x < 1 for a positive finite inverse temperature and ferromagnetic coupling. Use a uniformly selected single-site proposal and the standard Metropolis acceptance rule. Then

    acceptance(B) − acceptance(A) = 4 x (1−x) (1−x⁴) / [7 Z(x)] > 0.

The ordering persists throughout the entire open temperature range. It concerns equilibrium-averaged acceptance, not mixing times.

## Derivation

A directed flip from cut size k to l contributes min(x^k,x^l) = x^max(k,l) to the numerator before dividing by 7 Z. Enumerating all 128 states and all seven choices per state gives the following coefficients.

| Exponent | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 0 | 12 | 68 | 176 | 304 | 260 | 76 | 0 |
| B | 0 | 16 | 64 | 176 | 304 | 256 | 80 | 0 |

Subtract and factor. Both rows sum to 896. At x = 1/2 the numerator gap is 15/16.

[Proof.lean](Proof.lean) checks exact equality of the joint histogram in base 256 and the move-count difference in base 1024. Even after adding four the largest possible count is below the base. The polynomial factorization is checked over integers and transfers by coefficient equality. The statistical interpretation and positivity argument above are written. [check.py](check.py) independently evaluates the two histograms.

Earlier work on [the bivariate Ising polynomial](https://www.sciencedirect.com/science/article/pii/S0166218X09000821) and [distinguishing co-Ising graphs](https://arxiv.org/abs/1307.1114) establishes the context. The candidate contribution is the explicit all-temperature Metropolis acceptance gap for this pair. No priority claim is made for the graphs.

## Reproduction and credits

From this directory, run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.9 or later and assertions enabled.

RahSwe requested the study. OpenAI Codex developed the construction, wrote the checks and drafted the paper. Priority remains open. The text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and the code under [Apache 2.0](../LICENSE).
