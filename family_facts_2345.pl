% База фактов о семье на языке Prolog

% Предикаты для родительских отношений
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Производные предикаты
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% Браки
married(tom, eve).
married(bob, sarah).
married(pat, john).

% Возраст (в годах)
age(tom, 65).
age(eve, 62).
age(bob, 40).
age(sarah, 38).
age(liz, 35).
age(ann, 18).
age(pat, 32).
age(john, 34).
age(jim, 5).