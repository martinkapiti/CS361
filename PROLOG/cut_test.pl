% cut_test.pl

% Tests for cut.pl

:- consult(testing).
:- consult(cut).

% f(x) = if x=0 then 1 else 5, written with a cut
:- test("f(0,Y) gives Y = 1", (f(0,Y), Y == 1)).
% Without the cut, the second rule would also give Y = 5
:- test("f(0,Y) gives only one answer thanks to the cut", (findall(Y, f(0,Y), L), L == [1])).
:- test("f(3,Y) gives Y = 5", (f(3,Y), Y == 5)).
:- test("f(1,Y) gives Y = 5", (f(1,Y), Y == 5)).
:- test("f(100,Y) gives only Y = 5", (findall(Y, f(100,Y), L), L == [5])).
:- test("f(0,1) is true", f(0,1)).
:- test("f(7,5) is true", f(7,5)).
:- test("f(7,1) is false", \+ f(7,1)).
:- test("f(7,6) is false", \+ f(7,6)).

% The slide says that it is the same as the f without the cut (functions.pl).
% It is the same for 0 and for the positive numbers, but these 3 tests show
% answers that are different:
% - a negative number gives 5 here (it is the else) but no answer in functions.pl
:- test("f(-2,Y) gives Y = 5", (f(-2,Y), Y == 5)).
% - there is no X>0 anymore, so it is not an error to give something else
:- test("f(a,Y) gives Y = 5", (f(a,Y), Y == 5)).
% - f(0,5) does not match the first rule, so the cut is never reached and
%   the second rule answers true. It is false in functions.pl
:- test("f(0,5) is true (it should be false)", f(0,5)).

% Bubble sort
% The goal of the slide
:- test("bsort([5,2,3,1],Ans) gives Ans = [1,2,3,5]", (bsort([5,2,3,1],Ans), Ans == [1,2,3,5])).
% On the slide there is No after the ; so there is only one answer
:- test("bsort([5,2,3,1],Ans) gives only one answer", (findall(Ans, bsort([5,2,3,1],Ans), L), L == [[1,2,3,5]])).
% The lists that are called in the trace of the slide
:- test("bsort([2,5,3,1],Ans) gives Ans = [1,2,3,5]", (bsort([2,5,3,1],Ans), Ans == [1,2,3,5])).
:- test("bsort([2,3,5,1],Ans) gives Ans = [1,2,3,5]", (bsort([2,3,5,1],Ans), Ans == [1,2,3,5])).
:- test("bsort([2,3,1,5],Ans) gives Ans = [1,2,3,5]", (bsort([2,3,1,5],Ans), Ans == [1,2,3,5])).
:- test("bsort([2,1,3,5],Ans) gives Ans = [1,2,3,5]", (bsort([2,1,3,5],Ans), Ans == [1,2,3,5])).
:- test("bsort([1,2,3,5],Ans) gives Ans = [1,2,3,5]", (bsort([1,2,3,5],Ans), Ans == [1,2,3,5])).
% Small lists
:- test("bsort([],S) gives S = []", (bsort([],S), S == [])).
:- test("bsort([1],S) gives S = [1]", (bsort([1],S), S == [1])).
:- test("bsort([1,2],S) gives S = [1,2]", (bsort([1,2],S), S == [1,2])).
:- test("bsort([2,1],S) gives S = [1,2]", (bsort([2,1],S), S == [1,2])).
% A list that is already sorted and a list that is in the reverse order
:- test("bsort([1,2,3,4,5],S) gives S = [1,2,3,4,5]", (bsort([1,2,3,4,5],S), S == [1,2,3,4,5])).
:- test("bsort([5,4,3,2,1],S) gives S = [1,2,3,4,5]", (bsort([5,4,3,2,1],S), S == [1,2,3,4,5])).
% The same number several times: bsort keeps the duplicates
% (the built-in sort removes them)
:- test("bsort([3,1,3,1],S) gives S = [1,1,3,3]", (bsort([3,1,3,1],S), S == [1,1,3,3])).
:- test("bsort([2,2,2],S) gives S = [2,2,2]", (bsort([2,2,2],S), S == [2,2,2])).
% Negative numbers and reals
:- test("bsort([0,-5,3,-1],S) gives S = [-5,-1,0,3]", (bsort([0,-5,3,-1],S), S == [-5,-1,0,3])).
:- test("bsort([2.5,1,3,0.5],S) gives S = [0.5,1,2.5,3]", (bsort([2.5,1,3,0.5],S), S == [0.5,1,2.5,3])).
% Goals without variables
:- test("bsort([2,1],[1,2]) is true", bsort([2,1],[1,2])).
:- test("bsort([2,1],[2,1]) is false", \+ bsort([2,1],[2,1])).
:- test("bsort([3,1,2],[1,3,2]) is false", \+ bsort([3,1,2],[1,3,2])).
% Longer lists
% msort is the built-in sort that keeps the duplicates
:- test("bsort gives the same answer as msort for [4,8,1,9,4,2,7,0,6,3]",
	(bsort([4,8,1,9,4,2,7,0,6,3],S1), msort([4,8,1,9,4,2,7,0,6,3],S2), S1 == S2)).
% numlist(1,30,L) gives L = [1,2,...,30]
:- test("bsort of [30,29,...,1] gives [1,2,...,30]",
	(numlist(1,30,Sorted), reverse(Sorted,Reversed), bsort(Reversed,S), S == Sorted)).
:- test("bsort keeps the number of elements", (bsort([9,7,8,7,9],S), length(S,5))).
% B<A needs numbers
:- test("bsort([b,a],S) gives an error because it only sorts numbers", gives_error(bsort([b,a],_))).

% The trace of the slide for the bubble sort: bsort is called with
% [5,2,3,1], [2,5,3,1], [2,3,5,1], [2,3,1,5], [2,1,3,5] and [1,2,3,5]
:- writeln("Trace of bsort([5,2,3,1],Ans):").
:- trace(bsort/2).
:- bsort([5,2,3,1],_).
% stop the trace
:- trace(bsort/2, -all).

:- summary("cut_test").
