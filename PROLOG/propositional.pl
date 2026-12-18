% propositional.pl

% Logic program - Propositional case, from the PROLOG slides

% It is a propositional logic program of 5 rules.
% The first 3 rules have an empty body and represent facts.

% e <-
e.
% f <-
f.
% b <-
b.
% c <- a,b
c :- a, b.
% a <- e,f
a :- e, f.

% Goal to prove:
% c.
% c is reduced to a,b then to e,f,b. The three subgoals are facts so
% the goal c follows from the program.
