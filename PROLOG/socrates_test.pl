% socrates_test.pl

% Tests for socrates.pl

:- consult(testing).
:- consult(socrates).

% The goal to prove of the slide
:- test("mortal(socrates) is true", mortal(socrates)).
:- test("man(socrates) is true", man(socrates)).

% Goals with a variable
% findall gives the list of all the answers for X
:- test("mortal(X) gives only X = socrates", (findall(X, mortal(X), L), L == [socrates])).
:- test("man(X) gives only X = socrates", (findall(X, man(X), L), L == [socrates])).

% Closed world assumption: if we cannot prove something, it is false
:- test("mortal(plato) is false", \+ mortal(plato)).
:- test("man(plato) is false", \+ man(plato)).
:- test("mortal(zeus) is false", \+ mortal(zeus)).

% Modus Ponens with Variables: man(X) and man(socrates) are unified
% with the substitution X = socrates
:- test("man(X) = man(socrates) gives X = socrates", (man(X) = man(socrates), X == socrates)).

:- summary("socrates_test").
