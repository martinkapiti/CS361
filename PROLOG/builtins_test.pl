% builtins_test.pl

% Tests for the predefined things of the slides "Prolog language" and
% "Lists in PROLOG". There is no program to load.

:- consult(testing).

% Numbers: 3, 2.5
:- test("3 is an integer", integer(3)).
:- test("2.5 is a float", float(2.5)).

% Strings: "Hello"
:- test("\"Hello\" is a string", string("Hello")).
:- test("\"Hello\" has 5 characters", string_length("Hello", 5)).
:- test("\"\" has 0 characters", string_length("", 0)).

% Assignment: is
:- test("X is 4+5 gives X = 9", (X is 4+5, X == 9)).
:- test("X = 4+5 does not compute, X is the term 4+5", (X = 4+5, X == 4+5)).
:- test("9 is 4+5 is true", 9 is 4+5).
:- test("8 is 4+5 is false", \+ 8 is 4+5).
:- test("X is Y+1 gives an error when Y has no value", gives_error(_ is _+1)).

% Predefined functions
:- test("X is 7-10 gives X = -3", (X is 7-10, X == -3)).
:- test("X is 4+5 gives X = 9", (X is 4+5, X == 9)).
:- test("X is 6*7 gives X = 42", (X is 6*7, X == 42)).
:- test("X is 7/2 gives X = 3.5", (X is 7/2, X =:= 3.5)).
:- test("X is 8/2 gives X = 4", (X is 8/2, X =:= 4)).
:- test("X is 2^10 gives X = 1024", (X is 2^10, X == 1024)).
:- test("X is 7 mod 2 gives X = 1", (X is 7 mod 2, X == 1)).
:- test("X is 10 mod 5 gives X = 0", (X is 10 mod 5, X == 0)).
:- test("X is abs(-5) gives X = 5", (X is abs(-5), X == 5)).
:- test("X is abs(5) gives X = 5", (X is abs(5), X == 5)).
:- test("X is min(3,7) gives X = 3", (X is min(3,7), X == 3)).
:- test("X is max(3,7) gives X = 7", (X is max(3,7), X == 7)).
:- test("X is sign(-4) gives X = -1", (X is sign(-4), X == -1)).
:- test("X is sign(4) gives X = 1", (X is sign(4), X == 1)).
:- test("X is sign(0) gives X = 0", (X is sign(0), X == 0)).
:- test("X is random(10) gives an integer from 0 to 9", (X is random(10), integer(X), X >= 0, X < 10)).
:- test("X is sqrt(16) gives X = 4.0", (X is sqrt(16), X =:= 4.0)).
:- test("X is sin(pi/2) gives X = 1.0", (X is sin(pi/2), X =:= 1.0)).
:- test("X is sin(0) gives X = 0.0", (X is sin(0), X =:= 0.0)).
:- test("X is cos(0) gives X = 1.0", (X is cos(0), X =:= 1.0)).
:- test("X is tan(0) gives X = 0.0", (X is tan(0), X =:= 0.0)).
:- test("X is log(1) gives X = 0.0", (X is log(1), X =:= 0.0)).
:- test("X is exp(0) gives X = 1.0", (X is exp(0), X =:= 1.0)).
:- test("X is log(exp(2)) gives X = 2.0", (X is log(exp(2)), X =:= 2.0)).
:- test("X is 2+3*4 gives X = 14 (* is done before +)", (X is 2+3*4, X == 14)).
:- test("X is (2+3)*4 gives X = 20", (X is (2+3)*4, X == 20)).

% Comparisons
% =:= the 2 sides have the same value
:- test("2+3 =:= 5 is true", 2+3 =:= 5).
:- test("2+3 =:= 6 is false", \+ 2+3 =:= 6).
:- test("2.0 =:= 2 is true", 2.0 =:= 2).
% =\= the 2 sides do not have the same value
:- test("2+3 =\\= 6 is true", 2+3 =\= 6).
:- test("2+3 =\\= 5 is false", \+ 2+3 =\= 5).
% \== the 2 sides are not the same term (nothing is computed)
:- test("a \\== b is true", a \== b).
:- test("a \\== a is false", \+ a \== a).
:- test("2+3 \\== 5 is true because 2+3 is not computed", 2+3 \== 5).
% > < >= =<
:- test("3 > 2 is true", 3 > 2).
:- test("2 > 3 is false", \+ 2 > 3).
:- test("3 > 3 is false", \+ 3 > 3).
:- test("2 < 3 is true", 2 < 3).
:- test("3 < 2 is false", \+ 3 < 2).
:- test("3 >= 3 is true", 3 >= 3).
:- test("4 >= 3 is true", 4 >= 3).
:- test("2 >= 3 is false", \+ 2 >= 3).
:- test("3 =< 3 is true", 3 =< 3).
:- test("2 =< 3 is true", 2 =< 3).
:- test("4 =< 3 is false", \+ 4 =< 3).
:- test("2+2 < 2*3 is true (the 2 sides are computed)", 2+2 < 2*3).
:- test("a < 3 gives an error because a is not a number", gives_error(a < 3)).

% Checking the types
:- test("var(X) is true when X has no value", var(_)).
:- test("var(X) is false after X = 5", (X = 5, \+ var(X))).
:- test("var(a) is false", \+ var(a)).
:- test("nonvar(a) is true", nonvar(a)).
:- test("nonvar(X) is false when X has no value", \+ nonvar(_)).
:- test("nonvar(X) is true after X = 5", (X = 5, nonvar(X))).
:- test("integer(3) is true", integer(3)).
:- test("integer(2.5) is false", \+ integer(2.5)).
:- test("integer(a) is false", \+ integer(a)).
:- test("float(2.5) is true", float(2.5)).
:- test("float(3) is false", \+ float(3)).
:- test("number(5) is true", number(5)).
:- test("number(2.5) is true", number(2.5)).
:- test("number(a) is false", \+ number(a)).
:- test("number(\"5\") is false", \+ number("5")).
:- test("atom(mary) is true", atom(mary)).
:- test("atom(3) is false", \+ atom(3)).
:- test("atom(\"Hello\") is false", \+ atom("Hello")).
:- test("atom(X) is false when X has no value", \+ atom(_)).
:- test("atom(likes(john,mary)) is false", \+ atom(likes(john,mary))).
:- test("string(\"Hello\") is true", string("Hello")).
:- test("string(hello) is false", \+ string(hello)).
:- test("string(5) is false", \+ string(5)).

% Lists
% [] is the empty list
:- test("[] is a list with 0 elements", length([], 0)).
% [X,Y] is a list with 2 elements
:- test("[X,Y] is a list with 2 elements", length([_,_], 2)).
:- test("[X,Y] = [1,2] gives X = 1 and Y = 2", ([X,Y] = [1,2], X == 1, Y == 2)).
:- test("[X,Y] = [1,2,3] is false", [_,_] \= [1,2,3]).
% [_,_,Y] is a list with 3 elements
:- test("[_,_,Y] is a list with 3 elements", length([_,_,_], 3)).
:- test("[_,_,Y] = [a,b,c] gives Y = c", ([_,_,Y] = [a,b,c], Y == c)).
% [X|Y] denotes a list with head X and tail Y
:- test("[X|Y] = [1,2,3] gives X = 1 and Y = [2,3]", ([X|Y] = [1,2,3], X == 1, Y == [2,3])).
:- test("[X|Y] = [1] gives X = 1 and Y = []", ([X|Y] = [1], X == 1, Y == [])).
:- test("[X|Y] = [] is false (the empty list has no head)", [_|_] \= []).
:- test("[1|[2,3]] is the same as [1,2,3]", [1|[2,3]] == [1,2,3]).

% Built-in functions on lists
% append(?List1, ?List2, ?List3)
:- test("append([1,2],[3],L) gives L = [1,2,3]", (append([1,2],[3],L), L == [1,2,3])).
:- test("append([],[],L) gives L = []", (append([],[],L), L == [])).
:- test("append(X,[3],[1,2,3]) gives X = [1,2]", (append(X,[3],[1,2,3]), X == [1,2])).
:- test("append([1],Y,[1,2,3]) gives Y = [2,3]", (append([1],Y,[1,2,3]), Y == [2,3])).
:- test("append(X,Y,[1,2]) gives 3 answers", (findall(X-Y, append(X,Y,[1,2]), L), length(L, 3))).
% length(?List1, ?Int)
:- test("length([a,b,c],N) gives N = 3", (length([a,b,c],N), N == 3)).
:- test("length([],N) gives N = 0", (length([],N), N == 0)).
:- test("length([a,b,c],3) is true", length([a,b,c],3)).
:- test("length([a,b,c],2) is false", \+ length([a,b,c],2)).
:- test("length(L,2) gives a list with 2 variables", (length(L,2), L = [_,_])).
% reverse(+List1, -List2)
:- test("reverse([1,2,3],L) gives L = [3,2,1]", (reverse([1,2,3],L), L == [3,2,1])).
:- test("reverse([],L) gives L = []", (reverse([],L), L == [])).
:- test("reverse([a],L) gives L = [a]", (reverse([a],L), L == [a])).
% member(?Elem, ?List)
:- test("member(2,[1,2,3]) is true", member(2,[1,2,3])).
:- test("member(4,[1,2,3]) is false", \+ member(4,[1,2,3])).
:- test("member(X,[a,b,c]) gives X = a, X = b and X = c", (findall(X, member(X,[a,b,c]), L), L == [a,b,c])).
% sort(+List, -Sorted) (to sort a list - it removes the duplicates)
:- test("sort([3,1,2],L) gives L = [1,2,3]", (sort([3,1,2],L), L == [1,2,3])).
:- test("sort([3,1,2,3,1],L) gives L = [1,2,3] (no duplicates)", (sort([3,1,2,3,1],L), L == [1,2,3])).
:- test("sort([],L) gives L = []", (sort([],L), L == [])).
:- test("sort([b,a,c,a],L) gives L = [a,b,c]", (sort([b,a,c,a],L), L == [a,b,c])).

:- summary("builtins_test").
