% cut.pl

% The cut (!) examples from the PROLOG slides

% Example 1:
% f(x) = if x=0 then 1 else 5
% Without the cut (it is in functions.pl) it is:
% f(0,1).
% f(X,5) :- X>0.
% With the cut it is the 2 lines below. On the slide the second line is
% f(X,5) :-. but that is not accepted by PROLOG, a rule with an empty
% body is written as a fact. X is replaced by _ because it is not used.
f(0,1) :- !.
f(_,5).

% Example 2: Bubble Sort
% The first rule looks for 2 elements A and B that are next to each other
% and in the wrong order (B<A). It swaps them and sorts the new list M.
% The cut makes sure that PROLOG does not come back to try another swap.
% The second rule is used when there is nothing to swap: the list is sorted.
bsort(L,S) :- append(U,[A,B|V],L), B<A, !,
	append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).

% Goal of the slide:
% bsort([5,2,3,1], Ans).
