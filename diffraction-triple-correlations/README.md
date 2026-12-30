# How far can triple correlations and local scans agree?

RahSwe · 30 December 2026 · Unrefereed

## Practical example in plain language

When two candidate crystal patterns fit the same measurements, request a scan spanning thirteen sites in the example ring. Repeating shorter scans cannot distinguish these candidates.

## Study materials

[Paper (PDF)](Paper.pdf) · [Lean certificate](Proof.lean) · [Python calculation](check.py) · [Results](results.txt)

![Two 72-site rings agree on every local word count through length twelve. A thirteen-site scan separates them.](Figure.png)

*Two 72-site rings agree on every local word count through length twelve. A thirteen-site scan separates them.*

On a labeled binary ring, a k-window histogram counts every consecutive k-bit word, allowing wraparound. The triple correlation at i,j counts occupied starts u with u+i and u+j occupied. Repeated offsets are allowed, so this includes all two-point data and hence ordinary diffraction intensities.

## An infinite family

For odd m ≥ 7 put N = 8m and D = 2(m−3). In both rings occupy the even sites 2t for which t modulo 4 is 0 or 1. In ring j, for j = 0,1, occupy odd sites 2t+1 when t+j modulo 2m lies in B = {0,1,m−2,m−1}. The two rings agree in every triple correlation and every window histogram up to length D. A four-point test in a window of length D+1 distinguishes them. Thus the required window length approaches one quarter of the circumference for this family.

## Proof

Fix the parity of the starting site and write it as 2t or 2t+1. As t runs modulo 4m, the pair of residues modulo 4 and 2m runs once through all pairs of matching parity. Pure even or pure odd event counts are unchanged by switching rings. For a mixed triple, one of the parity layers has only one constraint. A single constraint on either layer has equally many allowable even and odd residues. Summing over the compatible parities thus gives the same count in the two rings, since translating all odd constraints together preserves their total count.

For any collection of required occupied sites in a window of length D, the odd positions span at most m−4 in the t coordinate. Distinct odd dimers are separated by a nearest-end distance of at least m−3. So a satisfiable pattern requires either no odd sites, one odd site, or two consecutive sites in the odd layer. In the last case the possible dimer starts 0 and m−2 have opposite parity, also after the common shift. This gives equal counts as above even for arbitrarily many even constraints. Inclusion-exclusion over required zeros proves equality for complete binary words.

Now test positions 0,1,3,D. At even starts the two odd requirements again specify a dimer and contribute equally. At odd starts the two odd endpoints have separation m−3 in the odd layer. Only the ordered pair 1,m−2 has that difference in B. Thus t = 1−j modulo 2m. The two even sites require t+1 and t+2 to lie in {0,1} modulo 4, or t = 3 modulo 4. Exactly one compatible start exists for j = 0 and none for j = 1. The count gap is one. This proves the exact window threshold.

Rotations or reflections exchanging the layers are impossible because their occupied populations are 2m and 8. A layer-preserving rotation by 2c requires c = 0 modulo 4 and c = −1 modulo 2m. A reflection i → 2c−i requires c = 1 modulo 4 and c = m−1 modulo 2m, since the only reflecting sum of B is m−1. The latter follows from the unequal gaps between its two dimers. Both systems are inconsistent by parity.

## Verification

[Proof.lean](Proof.lean) checks the N = 72 case, including all 5,184 ordered offsets, the window threshold at 13, the four-point counts 1 and 0, and exclusion of rotations and reflections. Each packed triple digit is below 32 since only 26 sites are occupied. The window histogram uses seven bits per count for 72 starts. [check.py](check.py) recomputes these data without packed arithmetic and tests the threshold for odd m through 39. The infinite family is proved in writing.

[Keleti and Kolountzakis](https://arxiv.org/abs/math/0603415) study determination by triple correlations. The candidate refinement is the simultaneous exact window threshold for this family. No general optimality or priority is claimed.

## Reproduction and credits

From this directory, run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.9 or later and assertions enabled.

RahSwe requested the study. OpenAI Codex developed the construction, wrote the checks and drafted the paper. Priority remains open. The text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and the code under [Apache 2.0](../LICENSE).
