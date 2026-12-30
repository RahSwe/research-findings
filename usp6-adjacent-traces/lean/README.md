# Reconstructing a trace from adjacent powers in USp(6)

RahSwe • 30 December 2026

This archive accompanies the research note. It includes a standalone Std check, a complete mathlib proof of the Haar risk limits and an integer cross-check. The arithmetic application assumes full USp(6) Sato–Tate equidistribution. Nothing here proves that premise.

## Reproduce the checks

Install Lean 4.34.0 with elan. With lean and lake on PATH, run the following commands from this directory in a checkout of the repository

    sh verify.sh
    git clone --depth 1 --branch v4.34.0 https://github.com/leanprover-community/mathlib4.git mathlib
    (cd mathlib && lake exe cache get)
    sh check-haar.sh

You may pass an absolute path to an existing mathlib checkout as the first argument of check-haar.sh. The script checks the exact revision 5ed2965256430c3649e86755f9576b54eca72435. Building the second part requires the complete mathlib cache. The Python cross-check needs Python 3 and the standard library only.

The first script compiles the five shared Std modules and checks the local `Proof.lean` in findings 01–05. The second checks finding 06 and builds the complete optimality proof from the shared Std and mathlib sources. The local files import shared theorems, so keep the directory structure intact.

## Reading the proofs

- Moments.lean defines a signed row-shift evaluation of an alternating determinant.
- Stability.lean certifies it for any starting degree at least nine and any nonnegative lag, using affine expressions for the row exponents. The signed shifts have to stay within determinant support.
- Optimal.lean proves the lower bound for arbitrary unit-mass weights via discrete differences in a linearly ordered commutative ring.
- Rates.lean and Bridge.lean establish the exact lag sums and the parabolic upper bound with denominators cleared. The variance definition is a lag sum. HaarRisk.lean proves the expectation formula for real weights.
- Weyl.lean adapts the polynomial Haar integration theorem I_eq_J and the sixth moment by wE7. Its USp6 definition is from the Left to Solve statement credited to max-otc. The original problem theorem and its table are excluded. There is no import of a challenge file with an assumed solution.
- Corrected.lean addresses powers of the ordinary trace, with exponents zero through 35. These are distinct from traces of matrix powers.
- Mixed.lean addresses products of traces of matrix powers of arbitrary finite degrees. The target Jf is an exact rational functional on polynomials in the three elementary coefficients.
- chamber.py computes the 36 ordinary trace moments separately using returning walks in a rank-three Weyl chamber. It also prints rank-two counts to check the scope of the catalogue error.
- check.py is a separate check of the signed recurrence for small ranks.

## From Haar integration to the optimal error

1. [Sine.lean](Sine.lean) uses integration by parts to prove orthogonality for signed Chebyshev rows. [Powers.lean](Powers.lean) factors the reciprocal trace recurrence into three quadratic recurrences.
2. [Determinant.lean](Determinant.lean) pairs the rows with the Vandermonde determinant. [HaarWalk.lean](HaarWalk.lean) proves `OMA.USp.Rows.haarWalk` for every finite list of nonnegative powers, including repeated powers.
3. [Quadratic.lean](Quadratic.lean) expands the integrated square using the covariance at each lag. [Limit.lean](Limit.lean) normalizes the integer parabolic weights, bounds the infimum over signed real weights and proves the squeeze.
4. [HaarRisk.lean](HaarRisk.lean) proves that the traces are real and computes the Haar residual covariance. The theorem `haarRisk` identifies the literal integrated squared error with the lag formula. The theorem `finiteHaar` gives the finite bounds. The theorem `optimalHaar` proves that both scaled errors converge to 840 for each fixed starting degree at least nine.

The estimators use deterministic weights of sum one. Lean indexes observations from zero, so the first product is the trace at degree n times the trace at degree n+1. The infimum ranges over real sequences that vanish from index N onward. No assumption of independence between observations is used. See the [verification record](Optimality-verification.txt).

## Attribution and scope

The published challenge table at https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a138540.lean gives 14 at degree six instead of 15. Prior disproofs include https://github.com/lefttosolve2/open-math-agents/pull/255661 and https://github.com/lefttosolve2/open-math-agents/pull/399053. This archive does not claim priority for that observation, the Weyl formula, or the values of https://oeis.org/A138540. The independent computation in chamber.py uses no downloaded data.

Weyl.lean is derived from https://github.com/open-math-left-to-solve/open-math-agents/blob/cb18260bd4ce0db2ffe9bb6fb99eca7406ad3a4f/proofs/oeis-a138540.lean. See the source headers, LICENSE and NOTICE. New code is released under Apache-2.0. The accompanying research note is licensed separately under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).

RahSwe directed the study and reports Lean checks. OpenAI Codex assisted with the mathematical derivations, source review, programming, proof checking and drafting. This work has not been peer reviewed.
