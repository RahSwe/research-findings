# A second-neighbor interaction separates two spectra

RahSwe · 30 December 2026 · Unrefereed research note

## Practical example in plain language

When two vibration models predict the same frequencies, measure how each responds to coupling across two links before selecting a model for a chain of sensors.

## Study materials

[Paper](Paper.pdf) · [Lean proof](Proof.lean) · [Python check](check.py) · [Results](results.txt)

## When a longer interaction reveals the difference

Two chains of coupled sites can produce exactly the same energy levels in a short-range model. Allow each site to interact one place farther and the levels must differ. This suggests a test for a simulator. It does not show that an instrument could resolve the difference.

![Filled sites carry the contrast. Curves mark the added coupling between sites two positions apart.](Figure.png)

*Filled sites carry the contrast. Curves mark the added coupling between sites two positions apart.*

## Result

Two eight-site chains have equal spectra for every on-site contrast with nearest-neighbor coupling. Adding any nonzero second-neighbor coupling splits the spectra whenever the contrast is nonzero. The first separating trace is exactly the sixth.

## A controlled comparison

Use the known equicomposable strings A = 01001101 and B = 01101001. For every window length the histogram of the number of ones agrees. Use open boundaries, with no wraparound. Define a real symmetric matrix H for each string. Its diagonal is the bit times a contrast v. Entries one step away are 1, those two steps away are u, and all others are zero.

For an integer k ≥ 1 let the kth moment be the trace of the kth power of H, equivalently the sum of the kth powers of its eigenvalues. Moments one through five are identical for arbitrary real u and v. At order six the moment of B minus that of A is 6 v² u⁴. In particular at u = v = 1 the two sixth moments are 4731 and 4737.

## Counting closed walks

Start a walk at each of the eight sites in turn. At each step it may stay on a one, move one site, or move two sites. A stay contributes v and a two-site hop contributes u. Sum the weights of walks ending at their starting site. Matrix multiplication gives exactly the desired trace. The Python calculation keeps a separate integer count for each pair of exponents.

For a second check use base B₀ = 8388608. Encode a stay as B₀ and a double hop as B₀ to power nine. Up to eight steps, exponents a + 9b uniquely encode the numbers of stays a and double hops b. There are at most 8 times 5^8 walks, fewer than B₀, so coefficients cannot carry. A difference of six units at digit 38 therefore gives the stated monomial, since 38 = 2 + 9 times 4.

## Why the original spectra coincide

With u = 0 the eight encoded power traces agree for all contrasts by coefficient equality. Newton’s identities reconstruct the monic degree-eight characteristic polynomial from these traces. Its roots are the eigenvalues with multiplicity. For u and v both nonzero, the sixth-trace gap rules out equal eigenvalue multisets. A change in one spectral moment alone gives no practical noise threshold.

## Verification

Lean checks window counts and encoded traces. The digit argument, Newton identities and transfer to real coefficients are written. Python counts each type of closed walk separately.

Run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.10 or later and assertions enabled. Both use only standard libraries.

## Related work

[String reconstruction from substring compositions](https://people.csail.mit.edu/jayadev/papers/sidma-strings.pdf). The strings and their composition ambiguity are known. The candidate contribution is the exact spectral splitting law for this coupling model.

RahSwe requested the research. OpenAI Codex developed the examples, checks and draft. These are mathematical models without experimental validation. Priority remains open. Text and figures are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), code under [Apache 2.0](../LICENSE).
