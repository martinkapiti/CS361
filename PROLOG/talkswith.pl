% talkswith.pl

% The speaks / talkswith example from the PROLOG slides

speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(mary,english).

% 2 persons talk with each other when they speak the same language L
% and they are not the same person
talkswith(Person1,Person2) :- speaks(Person1,L),
	speaks(Person2,L), Person1 \= Person2.

% How to know who talks with who?
% talkswith(Person1,Person2).

% Goal without variables:
% talkswith(bob,allen).

% Goal with variables:
% talkswith(Who,allen).
