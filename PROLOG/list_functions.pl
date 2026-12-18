% list_functions.pl

% Definition of functions on lists from the PROLOG slides (Lists in PROLOG)

% member:
% X is a member of a list when it is the head of the list
% or when it is a member of the tail of the list.
% It replaces the member that is built-in.
member(X,[X|_]).
member(X,[_|Y]) :- member(X,Y).

% append:
% On the slide the first line is named append and the second line is
% named append1. The 2 lines have to be the same predicate, so both are
% named append1 here. That way it is also not mixed with the built-in append.
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).

% Goal of the slide:
% append1([english,russian],[spanish],L).
