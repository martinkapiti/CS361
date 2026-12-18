% list_functions_test.pl

% Tests for list_functions.pl

:- consult(testing).
:- consult(list_functions).

% member
:- test("member(1,[1,2,3]) is true (the head)", member(1,[1,2,3])).
:- test("member(2,[1,2,3]) is true (in the middle)", member(2,[1,2,3])).
:- test("member(3,[1,2,3]) is true (the last one)", member(3,[1,2,3])).
:- test("member(4,[1,2,3]) is false", \+ member(4,[1,2,3])).
:- test("member(a,[]) is false (nothing is a member of the empty list)", \+ member(a,[])).
:- test("member(a,[a]) is true", member(a,[a])).
:- test("member(b,[a]) is false", \+ member(b,[a])).
:- test("member(tom,[john,mary,tom]) is true", member(tom,[john,mary,tom])).
:- test("member([1,2],[[3],[1,2]]) is true (a list of lists)", member([1,2],[[3],[1,2]])).
:- test("member(1,[[1,2],[3]]) is false (1 is inside a list of the list)", \+ member(1,[[1,2],[3]])).
% member with a variable gives all the elements of the list
:- test("member(X,[a,b,c]) gives X = a, X = b and X = c", (findall(X, member(X,[a,b,c]), L), L == [a,b,c])).
:- test("member(X,[]) gives no answer", (findall(X, member(X,[]), L), L == [])).
:- test("member(a,[a,b,a]) is proved 2 times because a is there 2 times", (findall(yes, member(a,[a,b,a]), L), L == [yes,yes])).
:- test("member(X,[1,2,3]),X>1 gives X = 2 and X = 3", (findall(X, (member(X,[1,2,3]), X>1), L), L == [2,3])).
% member with a variable in the list
:- test("member(a,[X,b]) gives X = a", (member(a,[X,b]), X == a)).

% append1
% The goal of the slide
:- test("append1([english,russian],[spanish],L) gives L = [english,russian,spanish]",
	(append1([english,russian],[spanish],L), L == [english,russian,spanish])).
:- test("append1([],[],L) gives L = []", (append1([],[],L), L == [])).
:- test("append1([],[1,2],L) gives L = [1,2]", (append1([],[1,2],L), L == [1,2])).
:- test("append1([1,2],[],L) gives L = [1,2]", (append1([1,2],[],L), L == [1,2])).
:- test("append1([1],[2],L) gives L = [1,2]", (append1([1],[2],L), L == [1,2])).
:- test("append1([1,2],[3,4,5],L) gives L = [1,2,3,4,5]", (append1([1,2],[3,4,5],L), L == [1,2,3,4,5])).
:- test("append1([a,b],[a,b],L) gives L = [a,b,a,b]", (append1([a,b],[a,b],L), L == [a,b,a,b])).
:- test("append1([[1],[2]],[[3]],L) gives L = [[1],[2],[3]]", (append1([[1],[2]],[[3]],L), L == [[1],[2],[3]])).
:- test("append1([1,2],[3],L) gives only one answer", (findall(L, append1([1,2],[3],L), Ls), Ls == [[1,2,3]])).
% Goals without variables
:- test("append1([1,2],[3],[1,2,3]) is true", append1([1,2],[3],[1,2,3])).
:- test("append1([1,2],[3],[1,2]) is false", \+ append1([1,2],[3],[1,2])).
:- test("append1([1,2],[3],[3,1,2]) is false", \+ append1([1,2],[3],[3,1,2])).
% append1 can be used the other way to find the first or the second list
:- test("append1(X,[3],[1,2,3]) gives X = [1,2]", (append1(X,[3],[1,2,3]), X == [1,2])).
:- test("append1([1],Y,[1,2,3]) gives Y = [2,3]", (append1([1],Y,[1,2,3]), Y == [2,3])).
:- test("append1(X,[9],[1,2,3]) gives no answer", \+ append1(_,[9],[1,2,3])).
:- test("append1(X,Y,[1,2]) gives the 3 ways to cut [1,2] in 2 lists",
	(findall(X-Y, append1(X,Y,[1,2]), L), L == [[]-[1,2], [1]-[2], [1,2]-[]])).
% append1 gives the same answer as the built-in append
:- test("append1([1,2,3],[4,5],L) is the same as append([1,2,3],[4,5],L)",
	(append1([1,2,3],[4,5],L1), append([1,2,3],[4,5],L2), L1 == L2)).
% a long list: numlist(1,500,L) gives L = [1,2,...,500]
:- test("append1 of [1..500] and [501..1000] gives [1..1000]",
	(numlist(1,500,A), numlist(501,1000,B), numlist(1,1000,C), append1(A,B,L), L == C)).

% member and append1 together
:- test("member(spanish,L) is true for the L of append1([english,russian],[spanish],L)",
	(append1([english,russian],[spanish],L), member(spanish,L))).

% The picture of the slide for append: the trace of the 3 calls
% append1([english,russian],...), append1([russian],...) and append1([],...)
:- writeln("Trace of append1([english,russian],[spanish],L):").
:- trace(append1/3).
:- append1([english,russian],[spanish],_).
% stop the trace
:- trace(append1/3, -all).

:- summary("list_functions_test").
