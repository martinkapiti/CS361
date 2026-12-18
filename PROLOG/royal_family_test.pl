% royal_family_test.pl

% Tests for royal_family.pl

:- consult(testing).
:- consult(royal_family).

% The 5 facts
:- test("p(edward7,george5) is true", p(edward7,george5)).
:- test("p(victoria,edward7) is true", p(victoria,edward7)).
:- test("p(alexandra,george5) is true", p(alexandra,george5)).
:- test("p(george6,elizabeth2) is true", p(george6,elizabeth2)).
:- test("p(george5,george6) is true", p(george5,george6)).
:- test("there are 5 facts for p", (findall(X-Y, p(X,Y), L), length(L, 5))).

% Things that are not facts are false
:- test("p(george5,edward7) is false (it is the other way)", \+ p(george5,edward7)).
:- test("p(victoria,george5) is false (she is the grandparent)", \+ p(victoria,george5)).
:- test("p(victoria,victoria) is false", \+ p(victoria,victoria)).

% Goal without variables of the slide
:- test("g(victoria,george5) is true", g(victoria,george5)).

% The clause of the slide with X = victoria, Z = edward7, Y = george5
:- test("p(victoria,edward7),p(edward7,george5) is true", (p(victoria,edward7), p(edward7,george5))).
:- test("p(victoria,Z),p(Z,george5) gives Z = edward7", (p(victoria,Z), p(Z,george5), Z == edward7)).

% Other grandparents
:- test("g(edward7,george6) is true", g(edward7,george6)).
:- test("g(alexandra,george6) is true", g(alexandra,george6)).
:- test("g(george5,elizabeth2) is true", g(george5,elizabeth2)).

% A parent is not a grandparent
:- test("g(victoria,edward7) is false", \+ g(victoria,edward7)).
:- test("g(george5,george6) is false", \+ g(george5,george6)).
% A great grandparent is not a grandparent
:- test("g(victoria,george6) is false", \+ g(victoria,george6)).
:- test("g(victoria,elizabeth2) is false", \+ g(victoria,elizabeth2)).
% The other way is false
:- test("g(george5,victoria) is false", \+ g(george5,victoria)).
:- test("g(victoria,victoria) is false", \+ g(victoria,victoria)).

% Goal with variables of the slide: all the grandchildren of Victoria
:- test("g(victoria,X) gives only X = george5", (findall(X, g(victoria,X), L), L == [george5])).

% Other goals with variables
:- test("g(edward7,X) gives only X = george6", (findall(X, g(edward7,X), L), L == [george6])).
:- test("g(george5,X) gives only X = elizabeth2", (findall(X, g(george5,X), L), L == [elizabeth2])).
:- test("g(george6,X) gives no answer", (findall(X, g(george6,X), L), L == [])).
:- test("g(elizabeth2,X) gives no answer", (findall(X, g(elizabeth2,X), L), L == [])).
:- test("g(X,george6) gives X = edward7 and X = alexandra", (findall(X, g(X,george6), L), L == [edward7,alexandra])).
:- test("g(X,elizabeth2) gives only X = george5", (findall(X, g(X,elizabeth2), L), L == [george5])).
:- test("g(X,victoria) gives no answer", (findall(X, g(X,victoria), L), L == [])).
:- test("g(X,Y) gives the 4 grandparent pairs", (findall(X-Y, g(X,Y), L),
	L == [edward7-george6, victoria-george5, alexandra-george6, george5-elizabeth2])).

:- summary("royal_family_test").
