# A capacity trial for Glimmer

The KV cache stores intermediate results so each new token can reuse earlier work. A slot holds one stream. A growing server may briefly need the previous buffers and their replacements at once.

Run `python3 planner.py --context 32768 --kv-budget-mib 4004 --cache-mib 4096`. The two budgets are separate. A zero maximum means no positive context fits. Add `--assistant-layers 5` only for the example snapshot layout with five sliding layers, eight KV heads and width 128. This option leaves the live target calculation unchanged.

| Parallel streams | Total tokens per stream | Steady target MiB | Last resize MiB | Fits 4004 MiB with 10% surcharge |
|---:|---:|---:|---:|:---:|
| 4 | 32768 | 2288 | 4004 | No |
| 5 | 20480 | 2080 | 3744 | No |
| 5 | 18432 | 1950 | 3510 | Yes |
| 6 | 16384 | 2184 | 4004 | No |
| 6 | 12288 | 1872 | 3432 | Yes |

The 4004 MiB comparison holds the baseline target peak fixed. It is not a measurement of free memory. For n streams the ramp uses (2n − 1) times the slot size. Six streams at 16384 have the same target peak as four at 32768 because 11 × 364 = 7 × 572. Request length includes the system prompt, conversation history and output allowance. Reject overflow or route to a long-context queue. Never silently truncate.

## Suggested first experiment

1. On a separate test instance, pin the model, quantization, engine revision, draft settings, sampling and cache policy. Check that the selected backend supports the intended context and concurrency.
2. Replay the same short-request trace at four by 32768 and five by 18432. Try six by 12288 only if all requests fit. Report excluded long requests separately. Keep the same arrival times and generated lengths.
3. For each configuration measure a cold ramp with occupied streams, a warm steady run and a burst after cache pressure. Repeat in shuffled order. Record peak resident and device memory, swaps, errors, cache hits, committed tokens per second, completed requests per minute, p95 first-token latency and p95 inter-token delay.
4. Check deterministic output parity on a fixed greedy set and account for any mismatches. Adopt a change only if goodput within the existing latency targets improves without correctness failures or unsafe memory pressure. Include draft buffers, weights, scratch, allocator retention and the separate prompt cache when assessing headroom.

## Implementation basis

The [pinned backend](https://github.com/ashhart/TensorFold/blob/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer/backend.zig) assigns the first free slot. [State allocation](https://github.com/ashhart/TensorFold/blob/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer/state.zig) grows the target from one eager slot. [Snapshot sizing](https://github.com/ashhart/TensorFold/blob/1b260a2e1091eeaf27a1cb4db2536bf66a37367b/zig/src/families/muse_glimmer/snapshot.zig) uses retained history. Check these functions against the deployed version. The planner assumes a fixed profile and no extra buffer retention across growth steps.
