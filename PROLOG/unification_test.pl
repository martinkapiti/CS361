% unification_test.pl

% Tests for the Unification slides
% There is no program to load: = is the unification in PROLOG,
% \= is true when 2 terms can not be unified,
% == is true when 2 terms are already the same.

:- consult(testing).

% Examples of the Unification slide
% How to make brotherof(john,X) and brotherof(Y,bill) equal?
% With the substitution: X = bill, Y = john
:- test("brotherof(john,X) = brotherof(Y,bill) gives X = bill and Y = john",
	(brotherof(john,X) = brotherof(Y,bill), X == bill, Y == john)).
% How to make b and b equal? With the substitution: id (identity)
:- test("b = b is true", b = b).

% Modus Ponens with Variables
:- test("man(X) = man(socrates) gives X = socrates", (man(X) = man(socrates), X == socrates)).
:- test("after man(X) = man(socrates), mortal(X) is mortal(socrates)",
	(man(X) = man(socrates), mortal(X) == mortal(socrates))).

% The rules of the Unification algorithm slide

% Delete: s = s is always true
:- test("f(a,b) = f(a,b) is true", f(a,b) = f(a,b)).
:- test("X = X is true", (X = X)).

% Decompose: f(s1,...,sn) = f(t1,...,tn) becomes s1 = t1, ..., sn = tn
:- test("f(X,b) = f(a,Y) gives X = a and Y = b", (f(X,b) = f(a,Y), X == a, Y == b)).
:- test("p(X,g(Y)) = p(a,g(b)) gives X = a and Y = b", (p(X,g(Y)) = p(a,g(b)), X == a, Y == b)).
:- test("[X,Y] = [1,2] gives X = 1 and Y = 2", ([X,Y] = [1,2], X == 1, Y == 2)).

% Conflict: f(...) = g(...) fails if f is not g
:- test("a = b is false", a \= b).
:- test("f(a) = g(a) is false", f(a) \= g(a)).
:- test("brotherof(john,X) = sisterof(Y,bill) is false", brotherof(john,_) \= sisterof(_,bill)).
:- test("f(a) = f(a,b) is false (not the same number of arguments)", f(a) \= f(a,b)).
:- test("f(a,X) = f(b,Y) is false", f(a,_) \= f(b,_)).
:- test("john = 5 is false", john \= 5).

% Coalesce: X = Y makes the 2 variables the same variable
:- test("X = Y, Y = a gives X = a", (X = Y, Y = a, X == a)).
:- test("f(X,Y) = f(Y,a) gives X = a and Y = a", (f(X,Y) = f(Y,a), X == a, Y == a)).

% Eliminate: X = s replaces X by s everywhere
:- test("f(X,X) = f(a,Y) gives X = a and Y = a", (f(X,X) = f(a,Y), X == a, Y == a)).
:- test("f(X,X) = f(a,b) is false (X can not be a and b)", f(X,X) \= f(a,b)).

% Merge: X = s and X = t
:- test("X = f(Y), X = f(a) gives Y = a", (X = f(Y), X = f(a), Y == a)).
:- test("X = f(a), X = g(a) is false", \+ (X = f(a), X = g(a))).

% Check: X = s fails if X is a variable of s
% The = of PROLOG does not do this check, unify_with_occurs_check does it
:- test("unify_with_occurs_check(X,f(X)) is false", \+ unify_with_occurs_check(X,f(X))).
:- test("unify_with_occurs_check(X,f(Y)) gives X = f(Y)", (unify_with_occurs_check(X,f(Y)), X == f(Y))).

% Unification of a goal with the head of a rule
% The goal g(victoria,george5) and the head g(X,Y) of the royal family program
:- test("g(victoria,george5) = g(X,Y) gives X = victoria and Y = george5",
	(g(victoria,george5) = g(X,Y), X == victoria, Y == george5)).
% The goal talkswith(Who,allen) and the head talkswith(Person1,Person2)
:- test("talkswith(Who,allen) = talkswith(Person1,Person2) gives Person2 = allen",
	(talkswith(Who,allen) = talkswith(Person1,Person2), Person2 == allen, Who == Person1)).

% == does not unify, it only compares
:- test("X == a is false when X has no value", \+ _ == a).
:- test("X = a, X == a is true", (X = a, X == a)).

:- summary("unification_test").
