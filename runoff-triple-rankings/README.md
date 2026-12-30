# How many rankings determine a runoff winner?

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

An election software team can test how much ballot ordering information a stored summary must retain to reproduce a runoff. Use synthetic profiles to test winner reconstruction.

## Study materials

[Paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

## The same published totals can point to different winners

An election auditor can know how often everyone came first, second or last, and even how every group of three was ranked, yet still be unable to reproduce the winner. To audit transfers, retain the ballot information required by the counting rule under the applicable secrecy protections.

![One transferred vote changes the second elimination. Every round has distinct totals.](Figure.png)

*One transferred vote changes the second elimination. Every round has distinct totals.*

## Result

For every k ≥ 2, the smallest number of candidates above k in which full rank counts and all k-candidate ranking distributions can conceal a different instant-runoff winner is k+2. No elimination tie is needed.

## A 23-ballot example

Use complete rankings with the favorite first. The common ballots are DABCE once, ABCDE three times, BACDE four times, CABDE four times and EABCD seven times. Add DABCE, CEABD, EBACD and CDBAE to form the first profile. Swap the adjacent A and B on just those four added ballots for the second.

The first totals are A 3, B 4, C 6, D 2 and E 8. After eliminating D, the totals for A and B are 5 and 4 in one profile and 4 and 5 in the other. The survivor of that pair wins 14 to 9 against E. Both profiles have the same counts for each candidate in each position and the same distribution of complete rankings on every triple.

## Why k+2 is sharp

At k+1 candidates, rank counts fix the first elimination. The complete distribution on the remaining k names then fixes every subsequent round. At k names the profile itself is given. Use the same tie rule throughout.

For k+2 names take A, B, D, E and a fixed ordered list C of k−2 others. For each subset S of C and Z in {D,E}, write S in order, then Z, then AB, then the remaining C in order, then the other of D and E. Reverse AB when the size of S plus the indicator of Z=E is odd. Swap AB on every such ballot for the second profile.

The two Z choices cancel every rank change. A restriction omitting A or B sees no change. If it contains both and misses a member of C, toggling that member cancels the change. Otherwise it misses D and E, so the two Z choices cancel.

## Forcing the winner

Put T = 2^(k−1), g = T+1 and L = 2(k+1)g. Add common ballots to give D, A and B totals L, 2L and 2L+1. D already has one ballot. Send L/2 additional D ballots next to A and L/2−1 to B. For a ballot starting with A or B, put the other second. On D ballots place the remaining one third. Complete each added ranking identically across profiles.

Give the other k−1 names first totals 3L+jg for j from 1 to k−1 by adding common ballots that prefer A then B next. After D exits, A and B have 5L/2 and 5L/2+1 in opposite orders. The survivor receives both piles, exceeding all others. Only T original ballots can move between outsiders, fewer than the gaps g. The survivor therefore wins without ties.

## Verification

The Lean certificate checks the four changing ballots, valid full profiles and both elimination paths. Equal summaries extend by adding the common ballots. The general proof is written. Python tests k from 2 through 9.

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.10 or later and assertions enabled. Both use only standard libraries.

## Related work

[Theorem 3 on STV under limited subset queries](https://www.jamie.tuckerfoltz.com/Papers/2024-04-VoteQuery/main.pdf). Prior work establishes ambiguity with subset rankings alone. The extra information here is the complete position count for every candidate.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. These are mathematical models without experimental validation. Priority remains open. Text and figures are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), code under [Apache 2.0](../LICENSE).
