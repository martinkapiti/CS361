% royal_family.pl

% Logic program - With variables, from the PROLOG slides

% It is a logic program of 6 rules.
% The first 5 rules have an empty body and represent facts
% (about the British royal family).
% p(X,Y) means that X is a parent of Y.
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

% The last rule defines the grandparent relation in terms of the parent
% relation: X is a grandparent of Y if there is a third person Z, such
% that X is the parent of Z, and Z the parent of Y.
g(X,Y) :- p(X,Z), p(Z,Y).

% Goals:
% g(victoria, george5).
% g(victoria, X).	gives all the grandchildren of Victoria
