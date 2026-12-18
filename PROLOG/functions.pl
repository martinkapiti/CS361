% functions.pl

% Examples of programs from the PROLOG slides:
% explicit definitions and recursive definitions

% Explicit definition 1:
% f(x) = if x=0 then 1 else 5
f(0,1).
f(X,5) :- X>0.

% Explicit definition 2:
% g(x) = 2*x
g(X,Y) :- Y is 2*X.

% Recursive definition 1:
% fact(n) = if n=0 then 1 else n*fact(n-1)
factorial(0,1).
factorial(N,Result) :- N>0, M is N-1,
	factorial(M,SubResult), Result is N*SubResult.

% Recursive definition 2:
% fib(n) = if n=0 then 1 else if n=1 then 1 else fib(n-1)+fib(n-2)
fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
	fib(N2,R2), R is R1+R2.
