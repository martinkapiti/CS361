% talkswith_test.pl

% Tests for talkswith.pl

:- consult(testing).
:- consult(talkswith).

% The 4 facts
:- test("speaks(allen,russian) is true", speaks(allen,russian)).
:- test("speaks(bob,english) is true", speaks(bob,english)).
:- test("speaks(mary,russian) is true", speaks(mary,russian)).
:- test("speaks(mary,english) is true", speaks(mary,english)).
:- test("speaks(allen,english) is false", \+ speaks(allen,english)).
:- test("speaks(bob,russian) is false", \+ speaks(bob,russian)).
:- test("speaks(mary,L) gives L = russian and L = english", (findall(L, speaks(mary,L), Ls), Ls == [russian,english])).
:- test("speaks(P,russian) gives P = allen and P = mary", (findall(P, speaks(P,russian), Ps), Ps == [allen,mary])).
:- test("speaks(P,english) gives P = bob and P = mary", (findall(P, speaks(P,english), Ps), Ps == [bob,mary])).
:- test("speaks(P,spanish) gives no answer", (findall(P, speaks(P,spanish), Ps), Ps == [])).

% Goal without variables of the slide
% bob speaks english and allen does not, so it fails
:- test("talkswith(bob,allen) is false", \+ talkswith(bob,allen)).

% Goal with variables of the slide
% Who = allen fails because of Who \= allen, the answer is mary
:- test("talkswith(Who,allen) gives only Who = mary", (findall(Who, talkswith(Who,allen), L), L == [mary])).

% Other goals without variables
:- test("talkswith(allen,bob) is false", \+ talkswith(allen,bob)).
:- test("talkswith(allen,mary) is true (russian)", talkswith(allen,mary)).
:- test("talkswith(mary,allen) is true (russian)", talkswith(mary,allen)).
:- test("talkswith(bob,mary) is true (english)", talkswith(bob,mary)).
:- test("talkswith(mary,bob) is true (english)", talkswith(mary,bob)).

% Nobody talks with himself because of Person1 \= Person2
:- test("talkswith(mary,mary) is false", \+ talkswith(mary,mary)).
:- test("talkswith(allen,allen) is false", \+ talkswith(allen,allen)).
:- test("talkswith(bob,bob) is false", \+ talkswith(bob,bob)).
:- test("talkswith(X,X) gives no answer", (findall(X, talkswith(X,X), L), L == [])).

% Someone that is not in the facts
:- test("talkswith(john,mary) is false", \+ talkswith(john,mary)).
:- test("talkswith(mary,john) is false", \+ talkswith(mary,john)).

% Other goals with variables
:- test("talkswith(Who,bob) gives only Who = mary", (findall(Who, talkswith(Who,bob), L), L == [mary])).
:- test("talkswith(Who,mary) gives Who = allen and Who = bob", (findall(Who, talkswith(Who,mary), L), L == [allen,bob])).
:- test("talkswith(allen,Who) gives only Who = mary", (findall(Who, talkswith(allen,Who), L), L == [mary])).
:- test("talkswith(bob,Who) gives only Who = mary", (findall(Who, talkswith(bob,Who), L), L == [mary])).
:- test("talkswith(mary,Who) gives Who = allen and Who = bob", (findall(Who, talkswith(mary,Who), L), L == [allen,bob])).

% How to know who talks with who?
:- test("talkswith(X,Y) gives the 4 pairs", (findall(X-Y, talkswith(X,Y), L),
	L == [allen-mary, bob-mary, mary-allen, mary-bob])).

% Unification, Evaluation, Backtracking
% The 2 pictures of the slides, with the trace of speaks and talkswith.
% Goal without variables: speaks(bob,L) gives L = english, then
% speaks(allen,english) fails so talkswith(bob,allen) fails.
:- trace(speaks/2).
:- trace(talkswith/2).
:- writeln("Trace of talkswith(bob,allen):").
:- \+ talkswith(bob,allen).
% Goal with variables: the first answer of speaks(Who,L) is Who = allen but
% allen \= allen fails, so PROLOG goes back (Redo) until Who = mary.
:- writeln("Trace of talkswith(Who,allen):").
:- talkswith(_,allen).
% stop the trace
:- trace(speaks/2, -all).
:- trace(talkswith/2, -all).

:- summary("talkswith_test").
