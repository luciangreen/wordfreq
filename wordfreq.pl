%% wordfreq - Top-K word frequencies
%% Based on: Computational English, Text to Breasonings, Socratic research (keyword extraction)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(top(K, Words), Top) :-
    msort(Words, Sorted), counts(Sorted, Counts),
    maplist(key, Counts, Keyed), keysort(Keyed, ByFreq), pairs_values(ByFreq, Ranked),
    take(K, Ranked, Top).

counts([], []).
counts([W|Ws], [W-N|Cs]) :- run_len(W, Ws, 1, N, Rest), counts(Rest, Cs).
run_len(W, [X|Xs], N0, N, Rest) :- X == W, !, N1 is N0 + 1, run_len(W, Xs, N1, N, Rest).
run_len(_, Rest, N, N, Rest).

key(W-N, k(Neg, W)-(W-N)) :- Neg is -N.

take(0, _, []) :- !.
take(_, [], []) :- !.
take(K, [H|T], [H|R]) :- K1 is K - 1, take(K1, T, R).
