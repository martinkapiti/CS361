% testing.pl

% Helper predicates used by all the test files

:- dynamic counter/1.
:- dynamic failed/1.

counter(1).		% number of the next test
failed(0).		% number of tests that failed

% Prints the result of one test this way:
% Test 1 - PASS - name of the test
% A test passes when PROLOG can prove its goal.
test(Name, Goal) :-
	counter(N),
	result(Goal, Result),
	format("Test ~w - ~w - ~w~n", [N, Result, Name]),
	retract(counter(N)),
	Next is N+1,
	assert(counter(Next)).

% The result of a goal is PASS when the goal can be proved.
% It is FAIL when the goal can not be proved or when it gives an error.
result(Goal, 'PASS') :- catch(Goal, _, fail), !.
result(_, 'FAIL') :-
	retract(failed(F)),
	F1 is F+1,
	assert(failed(F1)).

% Is true when the goal gives an error (for example X is 1+a)
gives_error(Goal) :- catch((Goal, fail), _, true).

% Prints the number of tests and the number of failed tests of a file
summary(File) :-
	counter(N),
	Total is N-1,
	failed(F),
	format("~w: ~w tests, ~w failed~n", [File, Total, F]).
