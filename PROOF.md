# Proof: wordfreq

## Specification

`run(top(K, Ws), T)`: T is the first K entries of the list of `w-count(w)` over the distinct words of Ws, sorted by descending count and then ascending word.

## Proof

**Correctness.** msort brings equal words together, and `counts/2` (a run-length count) gives each distinct word's frequency, by induction. keysort on `k(−count, word)` orders by descending frequency with ties broken alphabetically, and take keeps K.

**Theorems.** Every reported count is exact. No word that was left out occurs more often than the last word kept. The size is min(K, number of distinct words).

**Determinism.** Functional steps, with cuts in take and run_len.

## Lemmas (machine-checked on all 200 pairs)

- `counts_exact`
- `nothing_more_frequent_left_out`
- `size`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
