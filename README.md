# Research findings

Research notes, mathematical proofs and reproducible calculations by RahSwe.

## Research index

[LLM efficiency and capacity](#llm-efficiency-and-capacity) · [Glimmer trial](slot-growth/Trial.md)

Browse the [seven-field comparisons](#finite-comparisons-across-seven-fields) or jump to [additional research](#additional-research), including the general tournament theorem and the USp(6) trace study.

- [Periodic signals](#periodic-signals)
- [Ordering and routing](#ordering-and-routing)
- [Systems with memory](#systems-with-memory)
- [Teams and resources](#teams-and-resources)
- [Allocation and inequality](#allocation-and-inequality)
- [Pairwise competition](#pairwise-competition)
- [Branching networks](#branching-networks)

## LLM efficiency and capacity

The collection has 100 studies. The 50 new notes below include 25 selected scheduling and allocation counterexamples and 25 engineering threshold calculations. They share methods. They do not establish 50 independent discoveries or measured speedups. Every study has a practical example in its directory.

**Start with Glimmer** · [Offline capacity planner](slot-growth/planner.py) · [Experiment and settings](slot-growth/Trial.md) · [Mathematical proof](slot-growth/Proof.lean)

At the same 4004 MiB target KV resize peak, the model permits four streams at 32768 tokens or six at 16384. Five at 18432 leave room for a 10% target surcharge. Other memory and latency constraints still apply. No live throughput test is claimed.

The first three groups give the largest input passing each stated inequality. Timing inputs are hypothetical. In the remaining groups, regret means extra cost compared with knowing the workload in advance. The numbers compare a fixed choice with an optimal lottery in expectation over repeated independent decisions. Lower is better. These are selected synthetic examples, with no established novelty claim.


### Glimmer capacity and memory

| Study and application | Model result | Materials |
|---|---|---|
| [The fourth slot can cost seven](slot-growth/) | 33,803 context tokens | [Paper](slot-growth/Paper.pdf) · [Lean](slot-growth/Proof.lean) |
| [Reserving slots before the first prompt](warm-reserve/) | 6 streams | [Paper](warm-reserve/Paper.pdf) · [Lean](warm-reserve/Proof.lean) |
| [Trading unused context for a fifth stream](context-exchange/) | 22,755 context tokens | [Paper](context-exchange/Paper.pdf) · [Lean](context-exchange/Proof.lean) |
| [When two context pools pay for themselves](mixed-pools/) | 624 extra shared cost in MiB | [Paper](mixed-pools/Paper.pdf) · [Lean](mixed-pools/Proof.lean) |
| [The one-row batch cliff](ring-boundary/) | 2,048 batch rows | [Paper](ring-boundary/Paper.pdf) · [Lean](ring-boundary/Proof.lean) |
| [How much history to copy during a ramp](copy-amplification/) | 14,598 tokens per occupied slot | [Paper](copy-amplification/Paper.pdf) · [Lean](copy-amplification/Proof.lean) |
| [Can packing a live window repay its scratch space?](ring-compaction/) | 79,872 scratch KiB per stream | [Paper](ring-compaction/Paper.pdf) · [Lean](ring-compaction/Proof.lean) |
| [Eight saved conversations in four GiB](snapshot-envelope/) | 34,122 prefix tokens | [Paper](snapshot-envelope/Paper.pdf) · [Lean](snapshot-envelope/Proof.lean) |
| [Reserving assistant history at cache admission](assistant-retention/) | 1 assistant layers | [Paper](assistant-retention/Paper.pdf) · [Lean](assistant-retention/Proof.lean) |
| [Sharing a frozen prefix across snapshots](prefix-deltas/) | 958,464 additional overhead in KiB | [Paper](prefix-deltas/Paper.pdf) · [Lean](prefix-deltas/Proof.lean) |
| [When to reuse complete snapshot chunks](chunk-reuse/) | 8,192 changed suffix tokens | [Paper](chunk-reuse/Paper.pdf) · [Lean](chunk-reuse/Proof.lean) |

### Inference kernels and scheduling

| Study and application | Model result | Materials |
|---|---|---|
| [Restoring a prefix versus recomputing it](restore-crossover/) | 105,216 fixed restore microseconds | [Paper](restore-crossover/Paper.pdf) · [Lean](restore-crossover/Proof.lean) |
| [When full attention overtakes local attention](window-traffic/) | 6,144 history tokens | [Paper](window-traffic/Paper.pdf) · [Lean](window-traffic/Proof.lean) |
| [A traffic budget for grouped query heads](grouped-read/) | 2 reads per shared row | [Paper](grouped-read/Paper.pdf) · [Lean](grouped-read/Proof.lean) |
| [Limiting redundant attention tile reads](tile-halo/) | 256 tile overlap rows | [Paper](tile-halo/Paper.pdf) · [Lean](tile-halo/Proof.lean) |
| [Bounded candidate transfer for exact greedy selection](logit-transfer/) | 1,578 candidates per partition | [Paper](logit-transfer/Paper.pdf) · [Lean](logit-transfer/Proof.lean) |
| [How small can prefill slices get?](prefill-slicing/) | 256 launch overhead per slice in microseconds | [Paper](prefill-slicing/Paper.pdf) · [Lean](prefill-slicing/Proof.lean) |
| [Keeping a decode deadline during prefill](decode-interleave/) | 942 prefill rows | [Paper](decode-interleave/Paper.pdf) · [Lean](decode-interleave/Proof.lean) |

### Serving economics

| Study and application | Model result | Materials |
|---|---|---|
| [How expensive may a verification round be?](draft-break-even/) | 11,760 round microseconds | [Paper](draft-break-even/Paper.pdf) · [Lean](draft-break-even/Proof.lean) |
| [Do four more draft positions repay verification?](draft-extension/) | 787 extra round microseconds | [Paper](draft-extension/Paper.pdf) · [Lean](draft-extension/Proof.lean) |
| [How much delay can batching tolerate?](batch-straggler/) | 2,600 extra wait in microseconds | [Paper](batch-straggler/Paper.pdf) · [Lean](batch-straggler/Proof.lean) |
| [Clearing a burst before the next arrival](queue-drain/) | 66 new tokens per second | [Paper](queue-drain/Paper.pdf) · [Lean](queue-drain/Proof.lean) |
| [When a cache hit justifies a longer queue](prefix-routing/) | 260 extra queue milliseconds | [Paper](prefix-routing/Paper.pdf) · [Lean](prefix-routing/Proof.lean) |
| [A transfer budget for split inference](pipeline-link/) | 3,072 link setup microseconds | [Paper](pipeline-link/Paper.pdf) · [Lean](pipeline-link/Proof.lean) |
| [When to keep an adapter resident](adapter-amortization/) | 30 idle seconds | [Paper](adapter-amortization/Paper.pdf) · [Lean](adapter-amortization/Proof.lean) |

### KV memory and prefix reuse

| Study and application | Model result | Materials |
|---|---|---|
| [Which KV pages should stay resident?](kv-page-residency/) | 11 to 84/13 regret units | [Paper](kv-page-residency/Paper.pdf) · [Lean](kv-page-residency/Proof.lean) |
| [When to drain a cache write queue](cache-flush-timing/) | 70 to 923/22 regret units | [Paper](cache-flush-timing/Paper.pdf) · [Lean](cache-flush-timing/Proof.lean) |
| [Where to split a KV allocation](kv-slab-waste/) | 48 to 25 regret units | [Paper](kv-slab-waste/Paper.pdf) · [Lean](kv-slab-waste/Proof.lean) |
| [Allocating split attention workers](attention-worker-split/) | 16 to 102/11 regret units | [Paper](attention-worker-split/Paper.pdf) · [Lean](attention-worker-split/Proof.lean) |
| [Two checkpoints for nested prompts](nested-prefix-cuts/) | 10 to 84/13 regret units | [Paper](nested-prefix-cuts/Paper.pdf) · [Lean](nested-prefix-cuts/Proof.lean) |

### Serving and prefill

| Study and application | Model result | Materials |
|---|---|---|
| [Batch cuts that limit padding](prompt-padding/) | 3 to 20/9 regret units | [Paper](prompt-padding/Paper.pdf) · [Lean](prompt-padding/Proof.lean) |
| [Choosing three compiled shapes](graph-shape-menu/) | 26 to 1148/69 regret units | [Paper](graph-shape-menu/Paper.pdf) · [Lean](graph-shape-menu/Proof.lean) |
| [Reserving two large prefill slices](prefill-burst-slots/) | 9 to 35/6 regret units | [Paper](prefill-burst-slots/Paper.pdf) · [Lean](prefill-burst-slots/Proof.lean) |
| [Ordering four time-sensitive requests](decode-deadlines/) | 4 to 35/12 regret units | [Paper](decode-deadlines/Paper.pdf) · [Lean](decode-deadlines/Proof.lean) |
| [Ordering a two-stage handoff](prefill-decode-handoff/) | 3 to 5/2 regret units | [Paper](prefill-decode-handoff/Paper.pdf) · [Lean](prefill-decode-handoff/Proof.lean) |

### Mixture of experts

| Study and application | Model result | Materials |
|---|---|---|
| [Where to duplicate two experts](expert-replication/) | 56 to 255/8 regret units | [Paper](expert-replication/Paper.pdf) · [Lean](expert-replication/Proof.lean) |
| [Balancing expert placement and transfers](expert-boundaries/) | 11 to 39/5 regret units | [Paper](expert-boundaries/Paper.pdf) · [Lean](expert-boundaries/Proof.lean) |
| [Six places for staged expert work](expert-staging/) | 6 to 24/5 regret units | [Paper](expert-staging/Paper.pdf) · [Lean](expert-staging/Proof.lean) |
| [Partitioning a routed expert chain](expert-group-load/) | 92 to 3024/55 regret units | [Paper](expert-group-load/Paper.pdf) · [Lean](expert-group-load/Proof.lean) |
| [Which load spikes deserve prefetch?](expert-prefetch-timing/) | 6 to 56/15 regret units | [Paper](expert-prefetch-timing/Paper.pdf) · [Lean](expert-prefetch-timing/Proof.lean) |

### Drafting and adapters

| Study and application | Model result | Materials |
|---|---|---|
| [Setting draft quotas under uncertain acceptance](draft-quota/) | 26 to 252/11 regret units | [Paper](draft-quota/Paper.pdf) · [Lean](draft-quota/Proof.lean) |
| [Selecting verification candidates](verification-contention/) | 48 to 4081/130 regret units | [Paper](verification-contention/Paper.pdf) · [Lean](verification-contention/Proof.lean) |
| [Choosing two resident adapters](adapter-residency/) | 11 to 6 regret units | [Paper](adapter-residency/Paper.pdf) · [Lean](adapter-residency/Proof.lean) |
| [Grouping adapter ranks for scratch space](adapter-scratch/) | 58 to 1260/41 regret units | [Paper](adapter-scratch/Paper.pdf) · [Lean](adapter-scratch/Proof.lean) |
| [Dividing speculative tree width](draft-tree-width/) | 8 to 81/16 regret units | [Paper](draft-tree-width/Paper.pdf) · [Lean](draft-tree-width/Proof.lean) |

### Training and parallelism

| Study and application | Model result | Materials |
|---|---|---|
| [Controlling overflow in training packs](training-pack-overflow/) | 55 to 896/29 regret units | [Paper](training-pack-overflow/Paper.pdf) · [Lean](training-pack-overflow/Proof.lean) |
| [Finding pipeline bottlenecks](pipeline-stage-cuts/) | 5 to 42/13 regret units | [Paper](pipeline-stage-cuts/Paper.pdf) · [Lean](pipeline-stage-cuts/Proof.lean) |
| [Where to save two activations](activation-replay/) | 12 to 255/32 regret units | [Paper](activation-replay/Paper.pdf) · [Lean](activation-replay/Proof.lean) |
| [When to release gradient buckets](gradient-bucket-cuts/) | 2 to 12/7 regret units | [Paper](gradient-bucket-cuts/Paper.pdf) · [Lean](gradient-bucket-cuts/Proof.lean) |
| [Ordering activation releases](activation-release/) | 16 to 374/31 regret units | [Paper](activation-release/Paper.pdf) · [Lean](activation-release/Proof.lean) |

## Finite comparisons across seven fields

When do two systems that look identical in a summary require different decisions? Each study below holds a specified set of measurements fixed, exhibits two cases with different outcomes and tests one additional measurement.

**How to read the tables.** A and B give the measured outcomes in the two examples. The last column before the links counts how many originally ambiguous groups became unambiguous after adding the extra measurement, at the first size with a difference in the stated range.

In 21 studies the extra measurement resolved every group at that size, in eight it resolved some, and in ten it resolved none. These are exploratory checks on the same data used to find the examples. They do not predict success on larger systems.

[Download the comparison data](comparisons.csv) · [Verification and research scope](#verification-and-research-scope)

### Periodic signals

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [How long until the last blockage clears?](traffic-release-time/) | Steps to free flow | 2 | 3 | 0/1 | [PDF](traffic-release-time/Paper.pdf) · [Figure](traffic-release-time/Figure.png) · [Lean](traffic-release-time/Proof.lean) |
| [A six-slot surge hidden in four-slot data](rolling-demand-peak/) | Peak demand | 4 | 5 | 0/4 | [PDF](rolling-demand-peak/Paper.pdf) · [Figure](rolling-demand-peak/Figure.png) · [Lean](rolling-demand-peak/Proof.lean) |
| [Three timed signals can coincide only in one record](three-tap-coincidence/) | Coincidences | 0 | 1 | 1/1 | [PDF](three-tap-coincidence/Paper.pdf) · [Figure](three-tap-coincidence/Figure.png) · [Lean](three-tap-coincidence/Proof.lean) |
| [A lower peak can produce more overload](window-excess-load/) | Total excess | 6 | 8 | 3/4 | [PDF](window-excess-load/Paper.pdf) · [Figure](window-excess-load/Figure.png) · [Lean](window-excess-load/Proof.lean) |
| [Identical local patterns can change a toggle count](toggle-window-duty/) | Odd windows | 6 | 8 | 22/22 | [PDF](toggle-window-duty/Paper.pdf) · [Figure](toggle-window-duty/Figure.png) · [Lean](toggle-window-duty/Proof.lean) |
| [How a quiet interval escapes a short scan](longest-silent-period/) | Longest silence | 4 | 5 | 0/2 | [PDF](longest-silent-period/Paper.pdf) · [Figure](longest-silent-period/Figure.png) · [Lean](longest-silent-period/Proof.lean) |

### Ordering and routing

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [How many items can stay in order?](ordered-subsequence-retention/) | Retained items | 3 | 4 | 0/4 | [PDF](ordered-subsequence-retention/Paper.pdf) · [Figure](ordered-subsequence-retention/Figure.png) · [Lean](ordered-subsequence-retention/Proof.lean) |
| [Equal movement distances can require two extra swaps](permutation-repair-cost/) | Minimum swaps | 4 | 6 | 12/12 | [PDF](permutation-repair-cost/Paper.pdf) · [Figure](permutation-repair-cost/Figure.png) · [Lean](permutation-repair-cost/Proof.lean) |
| [The first and last readings miss a record update](record-high-updates/) | New maxima | 2 | 3 | 2/3 | [PDF](record-high-updates/Paper.pdf) · [Figure](record-high-updates/Figure.png) · [Lean](record-high-updates/Proof.lean) |
| [A hidden cost of retrieving items in order](prefix-retrieval-backlog/) | Cumulative extras | 7 | 11 | 6/8 | [PDF](prefix-retrieval-backlog/Paper.pdf) · [Figure](prefix-retrieval-backlog/Figure.png) · [Lean](prefix-retrieval-backlog/Proof.lean) |
| [One sorting pass leaves different disorder](single-stack-residual/) | Residual inversions | 1 | 2 | 1/1 | [PDF](single-stack-residual/Paper.pdf) · [Figure](single-stack-residual/Figure.png) · [Lean](single-stack-residual/Proof.lean) |
| [Identical jumps can double the busiest crossing](routing-cut-pressure/) | Peak crossings | 1 | 2 | 14/14 | [PDF](routing-cut-pressure/Paper.pdf) · [Figure](routing-cut-pressure/Figure.png) · [Lean](routing-cut-pressure/Proof.lean) |

### Systems with memory

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [A two-step burst keeps a queue busy longer](queue-backlog-area/) | Backlog area | 4 | 6 | 0/3 | [PDF](queue-backlog-area/Paper.pdf) · [Figure](queue-backlog-area/Figure.png) · [Lean](queue-backlog-area/Proof.lean) |
| [When a one-step controller falls behind](rate-limited-tracking/) | Absolute error | 2 | 3 | 1/1 | [PDF](rate-limited-tracking/Paper.pdf) · [Figure](rate-limited-tracking/Figure.png) · [Lean](rate-limited-tracking/Proof.lean) |
| [The same input statistics can hide a spill](storage-overflow-timing/) | Discarded units | 0 | 1 | 4/14 | [PDF](storage-overflow-timing/Paper.pdf) · [Figure](storage-overflow-timing/Figure.png) · [Lean](storage-overflow-timing/Proof.lean) |
| [How long does a switch remember a pulse?](hysteresis-on-time/) | Active slots | 3 | 4 | 2/2 | [PDF](hysteresis-on-time/Paper.pdf) · [Figure](hysteresis-on-time/Figure.png) · [Lean](hysteresis-on-time/Proof.lean) |
| [A longer alarm window catches one extra event](four-slot-threshold/) | Alarm windows | 0 | 1 | 6/6 | [PDF](four-slot-threshold/Paper.pdf) · [Figure](four-slot-threshold/Figure.png) · [Lean](four-slot-threshold/Proof.lean) |

### Teams and resources

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [A shift with no feasible assignment](four-role-staffing/) | Full assignments | 0 | 1 | 2/8 | [PDF](four-role-staffing/Paper.pdf) · [Figure](four-role-staffing/Figure.png) · [Lean](four-role-staffing/Proof.lean) |
| [When two teams can cover four tasks](two-team-coverage/) | Covering pairs | 0 | 1 | 1/2 | [PDF](two-team-coverage/Paper.pdf) · [Figure](two-team-coverage/Figure.png) · [Lean](two-team-coverage/Proof.lean) |
| [Two backed-up parts can share a single weak point](joint-supplier-exposure/) | Minimum joint pool | 2 | 3 | 3/3 | [PDF](joint-supplier-exposure/Paper.pdf) · [Figure](joint-supplier-exposure/Figure.png) · [Lean](joint-supplier-exposure/Proof.lean) |
| [Three groups can overlap without a shared member](project-overlap-triads/) | Overlap triangles | 0 | 1 | 1/1 | [PDF](project-overlap-triads/Paper.pdf) · [Figure](project-overlap-triads/Figure.png) · [Lean](project-overlap-triads/Proof.lean) |
| [When three teams depend on the same pair of tools](shared-equipment-triples/) | Shared pairs in triples | 0 | 1 | 0/1 | [PDF](shared-equipment-triples/Paper.pdf) · [Figure](shared-equipment-triples/Figure.png) · [Lean](shared-equipment-triples/Proof.lean) |
| [A redundant portfolio hidden by overlap data](portfolio-containment/) | Maximal portfolios | 2 | 3 | 0/2 | [PDF](portfolio-containment/Paper.pdf) · [Figure](portfolio-containment/Figure.png) · [Lean](portfolio-containment/Proof.lean) |

### Allocation and inequality

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [Equal concentration can hide a two-member majority](strict-majority-size/) | Smallest majority | 2 | 3 | 1/1 | [PDF](strict-majority-size/Paper.pdf) · [Figure](strict-majority-size/Figure.png) · [Lean](strict-majority-size/Proof.lean) |
| [Equal first three moments can miss a low holding](half-mean-headcount/) | Below half mean | 2 | 3 | 1/1 | [PDF](half-mean-headcount/Paper.pdf) · [Figure](half-mean-headcount/Figure.png) · [Lean](half-mean-headcount/Proof.lean) |
| [One extra container despite identical inequality](dedicated-container-rounding/) | Containers required | 6 | 7 | 1/1 | [PDF](dedicated-container-rounding/Paper.pdf) · [Figure](dedicated-container-rounding/Figure.png) · [Lean](dedicated-container-rounding/Proof.lean) |
| [An individual blocking stake hidden by moments](one-third-blocking-stake/) | Blocking holders | 0 | 1 | 1/1 | [PDF](one-third-blocking-stake/Paper.pdf) · [Figure](one-third-blocking-stake/Figure.png) · [Lean](one-third-blocking-stake/Proof.lean) |
| [A balancing cost hidden by equal dispersion](fractional-load-balancing/) | Scaled transfer cost | 24 | 27 | 2/2 | [PDF](fractional-load-balancing/Paper.pdf) · [Figure](fractional-load-balancing/Figure.png) · [Lean](fractional-load-balancing/Proof.lean) |

### Pairwise competition

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [Identical win totals can hide a missing two-step route](two-step-tournament-reach/) | Two-step leaders | 4 | 5 | 1/1 | [PDF](two-step-tournament-reach/Paper.pdf) · [Figure](two-step-tournament-reach/Figure.png) · [Lean](two-step-tournament-reach/Proof.lean) |
| [A hidden extra contradiction in a league table](ranking-disagreement-floor/) | Minimum disagreements | 3 | 4 | 0/2 | [PDF](ranking-disagreement-floor/Paper.pdf) · [Figure](ranking-disagreement-floor/Figure.png) · [Lean](ranking-disagreement-floor/Proof.lean) |
| [A random playoff order changes the favorite’s odds](sequential-playoff-bias/) | Winning orders | 262 | 310 | 4/6 | [PDF](sequential-playoff-bias/Paper.pdf) · [Figure](sequential-playoff-bias/Figure.png) · [Lean](sequential-playoff-bias/Proof.lean) |
| [How many four-player groups remain mutually reachable?](four-player-cyclic-cores/) | Strong quartets | 2 | 3 | 1/1 | [PDF](four-player-cyclic-cores/Paper.pdf) · [Figure](four-player-cyclic-cores/Figure.png) · [Lean](four-player-cyclic-cores/Proof.lean) |
| [How many direct wins have indirect support?](two-hop-win-support/) | Supported wins | 9 | 12 | 0/4 | [PDF](two-hop-win-support/Paper.pdf) · [Figure](two-hop-win-support/Figure.png) · [Lean](two-hop-win-support/Proof.lean) |

### Branching networks

| Study | Outcome | A | B | Resolved | Files |
|---|---|---:|---:|---:|---|
| [A central depot needs an extra unit of travel](tree-median-distance/) | One-depot cost | 17 | 18 | 7/7 | [PDF](tree-median-distance/Paper.pdf) · [Figure](tree-median-distance/Figure.png) · [Lean](tree-median-distance/Proof.lean) |
| [One relay can reach an extra site](two-hop-tree-coverage/) | Best coverage | 7 | 8 | 1/1 | [PDF](two-hop-tree-coverage/Paper.pdf) · [Figure](two-hop-tree-coverage/Figure.png) · [Lean](two-hop-tree-coverage/Proof.lean) |
| [Equal cut sizes can hide a direct hub link](adjacent-branch-points/) | Hub links | 0 | 1 | 1/3 | [PDF](adjacent-branch-points/Paper.pdf) · [Figure](adjacent-branch-points/Figure.png) · [Lean](adjacent-branch-points/Proof.lean) |
| [The leaf map can hide a deeper interior](deepest-tree-interior/) | Depth from leaves | 2 | 3 | 0/1 | [PDF](deepest-tree-interior/Paper.pdf) · [Figure](deepest-tree-interior/Figure.png) · [Lean](deepest-tree-interior/Proof.lean) |
| [A second depot still leaves a distance ambiguity](two-depot-tree-cost/) | Two-depot cost | 10 | 11 | 1/1 | [PDF](two-depot-tree-cost/Paper.pdf) · [Figure](two-depot-tree-cost/Figure.png) · [Lean](two-depot-tree-cost/Proof.lean) |
| [How many terminals depend on one junction?](terminal-fanout/) | Peak terminal count | 2 | 3 | 3/3 | [PDF](terminal-fanout/Paper.pdf) · [Figure](terminal-fanout/Figure.png) · [Lean](terminal-fanout/Proof.lean) |

## Verification and research scope

For the seven tables above, Lean 4.34.0 checks the concrete examples, their matching summaries and their different outcomes. The first size within the stated range, the maximum difference at that size and the extra measurement results come from exhaustive Python searches. Each folder includes its inputs, a standalone check, a results log, an illustrated paper and a plain-language interpretation.

The comparisons use exact mathematical models. Their practical applications are illustrative. Related work is linked in the papers. These AI-assisted studies are offered for review, with no claim of established priority or peer review.

## Additional research

### What can the same measurements hide?

The same summary can describe systems that behave differently. These examples show what extra information a decision may require. Each illustrated paper opens with a practical example and distinguishes the finite Lean checks from written proofs and computational searches.

| Field | Paper and result | Evidence |
|---|---|---|
| [Social Choice](runoff-triple-rankings/) | [Equal rank counts and triple rankings, different winners](runoff-triple-rankings/Paper.pdf) | [Figure](runoff-triple-rankings/Figure.png) · [Lean](runoff-triple-rankings/Proof.lean) |
| [Scheduling](scheduling-power-sums/) | [Five matching power sums, makespans 66 and 67](scheduling-power-sums/Paper.pdf) | [Figure](scheduling-power-sums/Figure.png) · [Lean](scheduling-power-sums/Proof.lean) |
| [Location Theory](two-center-homometry/) | [Equal distance data, service radii 2.5 and 3](two-center-homometry/Paper.pdf) | [Figure](two-center-homometry/Figure.png) · [Lean](two-center-homometry/Proof.lean) |
| [Random Walks](tree-return-escape/) | [Matching return histories, threefold early exit gap](tree-return-escape/Paper.pdf) | [Figure](tree-return-escape/Figure.png) · [Lean](tree-return-escape/Proof.lean) |
| [Wave Models](chain-spectral-splitting/) | [The sixth spectral moment separates two chains](chain-spectral-splitting/Paper.pdf) | [Figure](chain-spectral-splitting/Figure.png) · [Lean](chain-spectral-splitting/Proof.lean) |

### Further studies

Each directory contains one study, its paper, supporting proofs and reproduction instructions. These AI-assisted studies are unrefereed. The proof links identify what Lean checks. Each paper explains its assumptions and the scope of any further written arguments.

| Study | Paper | Lean verification |
|---|---|---|
| [Trace reconstruction in USp(6)](usp6-adjacent-traces/) | [PDF](usp6-adjacent-traces/Adjacent-traces.pdf) | [Reconstruction identities and Haar moments](usp6-adjacent-traces/lean/) |
| [Connectivity from eight projections](tomography-connectivity/) | [PDF](tomography-connectivity/Paper.pdf) | [Two 18 × 25 images](tomography-connectivity/Proof.lean) |
| [Triple correlations and local scans](diffraction-triple-correlations/) | [PDF](diffraction-triple-correlations/Paper.pdf) | [The 72-site pair and its threshold](diffraction-triple-correlations/Proof.lean) |
| [Ising spin-flip acceptance](ising-spin-flip-dynamics/) | [PDF](ising-spin-flip-dynamics/Paper.pdf) | [Histograms and polynomial factorization](ising-spin-flip-dynamics/Proof.lean) |
| [Network reliability under correlated failures](network-resilience-reversal/) | [PDF](network-resilience-reversal/Paper.pdf) | [Graph parameters, survival counts and threshold](network-resilience-reversal/Proof.lean) |
| [Tournaments with matching moments](tournament-alphabet-bound/) | [PDF](tournament-alphabet-bound/Paper.pdf) | [General theorem for all q, r ≥ 2](tournament-alphabet-bound/General/Sharp.lean) |

## Licenses

The papers, figures and research summaries are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Code is licensed under [Apache 2.0](LICENSE). See the [third-party notices](usp6-adjacent-traces/lean/NOTICE).
