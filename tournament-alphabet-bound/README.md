# A sharp alphabet bound for balanced tournaments with matching moments

RahSwe · 30 December 2026 · Unrefereed

## Practical example in plain language

A game designer testing nontransitive dice can use the bound to choose the smallest score range that permits the prescribed win cycle while keeping the requested moments equal.

## Study materials

[Paper (PDF)](Paper.pdf) · [Lean certificate](Proof.lean) · [Python calculation](check.py) · [Results](results.txt) · [General Lean proof](General/Sharp.lean)

![For fixed moment requirements an extra option increases the minimum alphabet only when the new option count is even.](Figure.png)

*For fixed moment requirements an extra option increases the minimum alphabet only when the new option count is even.*

## Statement

Fix a tournament on q labeled vertices. Let q ≥ 2, r ≥ 2 and m ≥ 1 be integers. A die is a strictly positive rational probability distribution on the same consecutive scores 0,…,m−1 as every other die. Rolls are independent. Require every die to have the moments of the discrete uniform law through degree r−1, including total mass. Score a comparison by the probability of winning minus the probability of losing, counting a tie as zero. Prescribe any orientation of every pair and require exactly the same positive margin on every oriented edge, with the size of that margin free.

The least possible alphabet size for **each** such tournament is

    m = r + 2 floor(q/2).

Every larger alphabet also works. The construction also realizes any rational skew matrix up to a common positive scale. The lower bound below is for tournaments of equal margin. It concerns distinct score values, not the number of physical faces.

## Proof

Write K(i,j) = sign(i−j). For the uniform vector u, Ku is affine in the index. Let V be the space of perturbations orthogonal to the vectors of monomial values of degrees 0 through r−1. For a law u+v the constraints say v belongs to V. Since r ≥ 2, the terms pairing any v with u vanish. Thus the margin matrix is the restriction of the alternating form K to the chosen perturbations.

For the lower bound divide out the common positive margin. The resulting integer skew matrix has entries ±1 off its diagonal. Its largest even leading principal submatrix has order d = 2 floor(q/2) and is invertible modulo two. Indeed it is I+J over the field of two elements, with J the all-ones matrix. Its square is I since d is even. The rank over the rationals is therefore at least d. The Vandermonde rank gives dim V = max(0,m−r), proving the lower bound.

For sufficiency, take any m ≥ r+d. The following shift argument works whether dim V is even or odd. Write B(x,y) = xᵀKy. Suppose x belongs to V and its last coordinate is zero. Shift x one place to the right, inserting zero at the start, to get Tx. No mass is lost. For k < r the shifted moment is the sum of x(i)(i+1)ᵏ, which vanishes by the binomial theorem. Hence Tx belongs to V.

Consecutive rows of K differ by 1 at the two adjacent positions and zero elsewhere. Subtract B(x,x) = 0 from B(Tx,x). Each surviving term is x(i)(x(i)+x(i+1)) for i from 0 to m−2. Because the shift preserves the sum of squares, this gives

    2 B(Tx,x) = ∑ᵢ (x(i) + Tx(i))².

If x pairs to zero with every vector in V, the left side vanishes. Then x(0) = 0 and x(i+1) = −x(i), so x vanishes. Thus the last coordinate detects any nonzero vector in the radical, the subspace pairing to zero with all of V.

Whenever at least two dimensions remain, choose a nonzero u with last coordinate zero. The detection property supplies a partner v, which we scale to B(u,v) = 1. Passing to the common orthogonal complement costs at most two dimensions and preserves detection. Indeed every y decomposes into a vector in that complement and a combination of u and v, since y + B(v,y)u − B(u,y)v lies in the complement.

For a nonzero pivot S(i,j), take a = S(:,j)/S(i,j) and b = S(i,:)ᵀ. Subtract abᵀ−baᵀ to clear rows and columns i,j. Repeat on the remaining indices. Each step uses one pair u,v to represent that term via the vectors a(k)u + b(k)v. Orthogonality ensures that the contributions add. At most floor(q/2) pairs suffice. For the resulting vectors x(k), add a common small positive multiple of each to the uniform law. One valid multiplier is 1 divided by m times the quantity 1 + ∑ₖ∑ᵢ |x(k)(i)|. This preserves strict positivity and scales every margin by the square of the multiplier.

## General Lean proof and review

[Sharp.lean](General/Sharp.lean) proves the equivalence for all alphabet sizes in `Dice.sharp`. The construction `Dice.upper` works for every rational skew matrix. The lower bound uses the tournament assumption. Independent rolls enter the definition of the margin through products of masses. A positive margin permits win probability below one half when ties occur.

[Verification log](General/verification.log) records the source digest and axiom lists. To reproduce using Lean 4.34.0, enter `General`, run `lake update`, then `lake exe cache get` and `sh verify.sh`. With an existing compiled mathlib checkout at the pinned revision, run `sh verify.sh /absolute/path/to/mathlib` instead.

A separate AI reviewer checked the written mathematics, reran the finite examples and examined the general Lean source for correspondence with the claim. It reported no substantive gap. This is separate from Lean verification and has not undergone human peer review.

## Reproduction and limits

[sharp.py](sharp.py) uses translates of the order-r finite difference stencil as a basis of V. These annihilate polynomials of degree below r, and their leading nonzero positions are distinct. The program clears all denominators and adds the same baseline to each score. It checks all 64 labeled four-option tournaments for r = 3 and constructs the five-option example for r = 8. [Weights](sharp.txt) are integer masses, with rows in option order and columns in score order.

[Proof.lean](Proof.lean) checks that the five 12-score laws have positive mass at every score, that moments 0 through 7 match the same uniform baseline, and that all 20 directed gaps have the prescribed signs and absolute integer numerator 5,318,784,900. Divide by (12 × 5,119,467)² to obtain the probability margin. The margin is small. This is an existence result. Lean also verifies a second construction's local ten-score building block from [check.py](check.py).

The [2017 Polymath discussion](https://gowers.wordpress.com/2017/04/28/a-potential-new-polymath-project-intransitive-dice/) already describes the equal-mean comparison matrix and cancellation against the uniform law. Akin's [Generalized Intransitive Dice](https://arxiv.org/abs/1901.09477) treats arbitrary tournaments using win probability above one half. The candidate contribution is the exact minimum common consecutive alphabet under the simultaneous uniform moment and equal-margin constraints. Priority has not been established.

## Reproduction and credits

From this directory, run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.9 or later and assertions enabled. Run `python3 sharp.py` for the sharp construction. The general proof requires mathlib and has separate instructions above.

RahSwe requested the study. OpenAI Codex developed the construction, wrote the checks and drafted the paper. Priority remains open. The text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and the code under [Apache 2.0](../LICENSE).
