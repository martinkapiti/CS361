% propositional_test.pl

% Tests for propositional.pl

:- consult(testing).
:- consult(propositional).

% The 3 facts
:- test("e is true", e).
:- test("f is true", f).
:- test("b is true", b).

% The 2 rules
:- test("a is true (a <- e,f)", a).
:- test("c is true (c <- a,b), it is the goal of the slide", c).

% The steps of the resolution of the slide:
% <- c is reduced to <- a,b and then to <- e,f,b
:- test("a,b is true", (a, b)).
:- test("e,f,b is true", (e, f, b)).

% Other goals
:- test("c,a,e,f,b is true", (c, a, e, f, b)).
:- test("c is proved only one time", (findall(yes, c, L), L == [yes])).

% d is not in the program so it can not be proved
:- test("d can not be proved", \+ catch(d, _, fail)).
:- test("c,d can not be proved", \+ catch((c, d), _, fail)).

:- summary("propositional_test").
