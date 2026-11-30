% Machine-checked lemmas for wordfreq: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(counts_exact).
lemma_name(nothing_more_frequent_left_out).
lemma_name(size).

lemma(counts_exact, top(_, Ws), T) :- forall(member(W-N, T), aggregate_all(count, member(W, Ws), N)).
lemma(nothing_more_frequent_left_out, top(_, Ws), T) :- ( last(T, _-Min) -> forall((member(W, Ws), \+ memberchk(W-_, T), aggregate_all(count, member(W, Ws), C)), C =< Min) ; true ).
lemma(size, top(K, Ws), T) :- sort(Ws, D), length(D, ND), length(T, L), L =:= min(K, ND).
