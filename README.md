# Research findings

Research notes, mathematical proofs and reproducible calculations by RahSwe.

## Studies

### [Reconstructing a trace from adjacent powers in USp(6)](usp6-adjacent-traces/)

Five related findings on how the choice of observations and weights affects reconstruction error. The study also checks the first 36 moments of the trace against OEIS A138540.

[Paper](usp6-adjacent-traces/Adjacent-traces.pdf) · [Findings and data](usp6-adjacent-traces/) · [Lean 4 proofs](usp6-adjacent-traces/lean/)

The study is unrefereed. Its documentation distinguishes machine-checked statements, written arguments and conditional applications. It also details third-party contributions and the use of OpenAI Codex.

## Five studies in discrete models

These unrefereed papers describe constructed mathematical examples. The table identifies the scope of each Lean check. Each directory also contains a written argument and an independent Python calculation.

| Study | Paper | Lean verification |
|---|---|---|
| [Connectivity from eight projections](01-tomography/) | [PDF](01-tomography/Paper.pdf) | [Two 18 × 25 images](01-tomography/Proof.lean) |
| [Triple correlations and local scans](02-diffraction/) | [PDF](02-diffraction/Paper.pdf) | [The 72-site pair and its threshold](02-diffraction/Proof.lean) |
| [Ising spin-flip acceptance](03-ising/) | [PDF](03-ising/Paper.pdf) | [Histograms and polynomial factorization](03-ising/Proof.lean) |
| [Network reliability under correlated failures](04-resilience/) | [PDF](04-resilience/Paper.pdf) | [Graph parameters, survival counts and threshold](04-resilience/Proof.lean) |
| [Tournaments with matching moments](05-tournaments/) | [PDF](05-tournaments/Paper.pdf) | [General theorem for all q, r ≥ 2](05-tournaments/General/Sharp.lean) |

## Licenses

The papers and research summaries are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Code is licensed under [Apache 2.0](LICENSE). See the [third-party notices](usp6-adjacent-traces/lean/NOTICE).
