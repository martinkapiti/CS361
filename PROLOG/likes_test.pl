% likes_test.pl

% Tests for likes.pl

:- consult(testing).
:- consult(likes).

% The 3 facts
:- test("likes(john,mary) is true", likes(john,mary)).
:- test("likes(mary,sue) is true", likes(mary,sue)).
:- test("likes(mary,tom) is true", likes(mary,tom)).
:- test("there are 3 facts for likes", (findall(X-Y, likes(X,Y), L), length(L, 3))).

% Who are the people that Mary likes?
% findall gives the list of all the answers for X
:- test("likes(mary,X) gives X = sue and X = tom", (findall(X, likes(mary,X), L), L == [sue,tom])).

% Other queries with a variable
:- test("likes(john,X) gives only X = mary", (findall(X, likes(john,X), L), L == [mary])).
:- test("likes(X,mary) gives only X = john", (findall(X, likes(X,mary), L), L == [john])).
:- test("likes(X,tom) gives only X = mary", (findall(X, likes(X,tom), L), L == [mary])).
:- test("likes(sue,X) gives no answer", (findall(X, likes(sue,X), L), L == [])).
:- test("likes(X,john) gives no answer", (findall(X, likes(X,john), L), L == [])).
:- test("likes(X,Y) gives the 3 facts in the order they are defined",
	(findall(X-Y, likes(X,Y), L), L == [john-mary, mary-sue, mary-tom])).

% Closed world assumption: if we cannot prove something, it is false
:- test("likes(mary,john) is false (likes is only one way)", \+ likes(mary,john)).
:- test("likes(john,sue) is false", \+ likes(john,sue)).
:- test("likes(tom,mary) is false", \+ likes(tom,mary)).
:- test("likes(mary,mary) is false", \+ likes(mary,mary)).
:- test("likes(bob,mary) is false (bob is not in the file)", \+ likes(bob,mary)).

% Constants are written in lower cases
:- test("likes(mary,Sue) gives an answer because Sue is a variable", likes(mary,_Sue)).

% Underscore characters are considered as variables
:- test("likes(mary,_) is true (mary likes someone)", likes(mary,_)).
:- test("likes(_,mary) is true (someone likes mary)", likes(_,mary)).
:- test("likes(tom,_) is false (tom does not like anyone)", \+ likes(tom,_)).

% A query with 2 goals: who likes someone that likes tom?
:- test("likes(X,Y),likes(Y,tom) gives X = john and Y = mary", (likes(X,Y), likes(Y,tom), X == john, Y == mary)).

:- summary("likes_test").
