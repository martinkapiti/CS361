% functions_test.pl

% Tests for functions.pl

:- consult(testing).
:- consult(functions).

% f(x) = if x=0 then 1 else 5
:- test("f(0,Y) gives Y = 1", (f(0,Y), Y == 1)).
:- test("f(0,Y) gives only one answer", (findall(Y, f(0,Y), L), L == [1])).
:- test("f(3,Y) gives Y = 5", (f(3,Y), Y == 5)).
:- test("f(1,Y) gives Y = 5", (f(1,Y), Y == 5)).
:- test("f(100,Y) gives only Y = 5", (findall(Y, f(100,Y), L), L == [5])).
:- test("f(0,1) is true", f(0,1)).
:- test("f(7,5) is true", f(7,5)).
:- test("f(0,5) is false", \+ f(0,5)).
:- test("f(7,1) is false", \+ f(7,1)).
:- test("f(7,6) is false", \+ f(7,6)).
% The rule is written with X>0, so there is no answer for a negative number
:- test("f(-2,Y) gives no answer", \+ f(-2,_)).
% X>0 needs a number
:- test("f(a,Y) gives an error", gives_error(f(a,_))).
:- test("f(X,5) gives an error because X has no value for X>0", gives_error(f(_,5))).

% g(x) = 2*x
:- test("g(3,Y) gives Y = 6", (g(3,Y), Y == 6)).
:- test("g(0,Y) gives Y = 0", (g(0,Y), Y == 0)).
:- test("g(1,Y) gives Y = 2", (g(1,Y), Y == 2)).
:- test("g(-4,Y) gives Y = -8", (g(-4,Y), Y == -8)).
:- test("g(2.5,Y) gives Y = 5.0", (g(2.5,Y), Y =:= 5.0)).
:- test("g(1000000,Y) gives Y = 2000000", (g(1000000,Y), Y == 2000000)).
:- test("g(3,6) is true", g(3,6)).
:- test("g(3,7) is false", \+ g(3,7)).
:- test("g(3,Y) gives only one answer", (findall(Y, g(3,Y), L), L == [6])).
% is needs the value of X, so g can not be used the other way
:- test("g(X,6) gives an error", gives_error(g(_,6))).

% factorial
:- test("factorial(0,X) gives X = 1", (factorial(0,X), X == 1)).
:- test("factorial(1,X) gives X = 1", (factorial(1,X), X == 1)).
:- test("factorial(2,X) gives X = 2", (factorial(2,X), X == 2)).
:- test("factorial(3,X) gives X = 6", (factorial(3,X), X == 6)).
:- test("factorial(4,X) gives X = 24 (the example of the trace slide)", (factorial(4,X), X == 24)).
:- test("factorial(5,X) gives X = 120", (factorial(5,X), X == 120)).
:- test("factorial(10,X) gives X = 3628800", (factorial(10,X), X == 3628800)).
:- test("factorial(20,X) gives X = 2432902008176640000", (factorial(20,X), X == 2432902008176640000)).
:- test("factorial(25,X) gives X = 15511210043330985984000000", (factorial(25,X), X == 15511210043330985984000000)).
:- test("factorial(6,X) gives 6 * factorial(5)", (factorial(6,X), factorial(5,Y), X =:= 6*Y)).
:- test("factorial(4,24) is true", factorial(4,24)).
:- test("factorial(4,25) is false", \+ factorial(4,25)).
:- test("factorial(0,0) is false", \+ factorial(0,0)).
:- test("factorial(0,X) gives only one answer", (findall(X, factorial(0,X), L), L == [1])).
:- test("factorial(5,X) gives only one answer", (findall(X, factorial(5,X), L), L == [120])).
% N>0 stops the recursion for a negative number
:- test("factorial(-1,X) gives no answer", \+ factorial(-1,_)).
:- test("factorial(-5,X) gives no answer", \+ factorial(-5,_)).

% fib
:- test("fib(0,R) gives R = 1", (fib(0,R), R == 1)).
:- test("fib(1,R) gives R = 1", (fib(1,R), R == 1)).
:- test("fib(2,R) gives R = 2", (fib(2,R), R == 2)).
:- test("fib(3,R) gives R = 3", (fib(3,R), R == 3)).
:- test("fib(4,R) gives R = 5", (fib(4,R), R == 5)).
:- test("fib(5,R) gives R = 8", (fib(5,R), R == 8)).
:- test("fib(6,R) gives R = 13", (fib(6,R), R == 13)).
:- test("fib(10,R) gives R = 89", (fib(10,R), R == 89)).
:- test("fib(15,R) gives R = 987", (fib(15,R), R == 987)).
:- test("fib(20,R) gives R = 10946", (fib(20,R), R == 10946)).
:- test("fib(9,R) gives fib(8) + fib(7)", (fib(9,R), fib(8,R1), fib(7,R2), R =:= R1+R2)).
:- test("fib(5,8) is true", fib(5,8)).
:- test("fib(5,9) is false", \+ fib(5,9)).
:- test("fib(0,R) gives only one answer", (findall(R, fib(0,R), L), L == [1])).
:- test("fib(1,R) gives only one answer", (findall(R, fib(1,R), L), L == [1])).
:- test("fib(10,R) gives only one answer", (findall(R, fib(10,R), L), L == [89])).
% N>1 stops the recursion for a negative number
:- test("fib(-1,R) gives no answer", \+ fib(-1,_)).

% Tracing in PROLOG
% The example of the slide: trace(factorial/2). and then the goal
% factorial(4,X). PROLOG prints all the calls and all the exits of
% factorial, like in the picture of the slide.
:- writeln("Trace of factorial(4,X):").
:- trace(factorial/2).
:- factorial(4,_).
% stop the trace
:- trace(factorial/2, -all).

:- summary("functions_test").
