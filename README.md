# wordfreq

Top-K word frequencies

Counts how often each word occurs and returns the K most frequent as `Word-Count`. Ties are broken alphabetically. It is used to choose keywords for a paper's abstract.

Based on: Computational English, Text to Breasonings, Socratic research (keyword extraction)

## Usage

```prolog
?- consult('wordfreq.pl').

?- run(top(1,[a]), Out).
Out = [a-1].

?- run(top(2,[b,a,b]), Out).
Out = [b-2,a-1].

?- run(top(3,[x,y]), Out).
Out = [x-1,y-1].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `wordfreq.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
