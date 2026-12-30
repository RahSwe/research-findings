# Reconstructing a trace from adjacent powers in USp(6)

RahSwe • 30 December 2026

This archive accompanies the research note. It contains two separate Lean builds and an integer cross-check. The arithmetic application assumes full USp(6) Sato–Tate equidistribution. Nothing here proves that premise.

## Reproduce the checks

Install Lean 4.34.0 with elan. With lean and lake on PATH, run the following commands from this directory in a checkout of the repository

    sh verify.sh
    git clone --depth 1 --branch v4.34.0 https://github.com/leanprover-community/mathlib4.git mathlib
    (cd mathlib && lake exe cache get)
    sh check-haar.sh

You may pass an absolute path to an existing mathlib checkout as the first argument of check-haar.sh. The script checks the exact revision 5ed2965256430c3649e86755f9576b54eca72435. Building the second part requires the complete mathlib cache. The Python cross-check needs Python 3 and the standard library only.

The first script compiles the five shared Std modules and checks the local `Proof.lean` in findings 01–05. The second compiles the three mathlib modules and checks finding 06. The local files import shared theorems, so keep the directory structure intact.

## Reading the proofs

- Moments.lean defines a signed row-shift evaluation of an alternating determinant.
- Stability.lean certifies it for any starting degree at least nine and any nonnegative lag, using affine expressions for the row exponents. The signed shifts have to stay within determinant support.
- Optimal.lean proves the lower bound for arbitrary unit-mass weights via discrete differences in a linearly ordered commutative ring.
- Rates.lean and Bridge.lean establish the exact lag sums and the parabolic upper bound with denominators cleared. The variance definition is a lag sum. The paper derives its expectation interpretation.
- Weyl.lean adapts the polynomial Haar integration theorem I_eq_J and the sixth moment by wE7. Its USp6 definition is from the Left to Solve statement credited to max-otc. The original problem theorem and its table are excluded. There is no import of a challenge file with an assumed solution.
- Corrected.lean addresses powers of the ordinary trace, with exponents zero through 35. These are distinct from traces of matrix powers.
- Mixed.lean addresses products of traces of matrix powers of arbitrary finite degrees. The target Jf is an exact rational functional on polynomials in the three elementary coefficients.
- chamber.py computes the 36 ordinary trace moments separately using returning walks in a rank-three Weyl chamber. It also prints rank-two counts to check the scope of the catalogue error.
- check.py is a separate check of the signed recurrence for small ranks.

The identification of the two evaluations (the polynomial functional and the signed shift recurrence) uses the written Weyl determinant argument. The finite inequalities imply the limiting constant by an ordinary squeeze. These steps are not represented as a single Lean theorem.

## Attribution and scope

The published challenge table at https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a138540.lean gives 14 at degree six instead of 15. Prior disproofs include https://github.com/lefttosolve2/open-math-agents/pull/255661 and https://github.com/lefttosolve2/open-math-agents/pull/399053. This archive does not claim priority for that observation, the Weyl formula, or the values of https://oeis.org/A138540. The independent computation in chamber.py uses no downloaded data.

Weyl.lean is derived from https://github.com/open-math-left-to-solve/open-math-agents/blob/cb18260bd4ce0db2ffe9bb6fb99eca7406ad3a4f/proofs/oeis-a138540.lean. See the source headers, LICENSE and NOTICE. New code is released under Apache-2.0. The accompanying research note is licensed separately under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).

RahSwe directed the study and reports Lean checks. OpenAI Codex assisted with the mathematical derivations, source review, programming, proof checking and drafting. This work has not been peer reviewed.
