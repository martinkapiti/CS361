% socrates.pl

% Aristotle Syllogism from the Predicate Logic slides

% Problem:
% All men are mortal.
% Socrates is a man.
% Therefore, Socrates is mortal.

% Hypotheses:
% man(x) -> mortal(x)
mortal(X) :- man(X).

% man(socrates)
man(socrates).

% Goal to prove:
% mortal(socrates).
