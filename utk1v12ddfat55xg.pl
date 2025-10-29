% База фактов о семье

% Предикаты для определения родительских отношений
% parent(X, Y) означает, что X - родитель Y
parent(anna, bob).
parent(anna, clara).
parent(mike, bob).
parent(mike, clara).
parent(bob, dave).
parent(bob, eve).
parent(clara, frank).
parent(john, anna).
parent(mary, anna).
parent(james, mike).
parent(lisa, mike).

% gender(X, Y) указывает пол человека X
gender(anna, female).
gender(mike, male).
gender(bob, male).
gender(clara, female).
gender(dave, male).
gender(eve, female).
gender(frank, male).
gender(john, male).
gender(mary, female).
gender(james, male).
gender(lisa, female).

% Предикаты для определения различных отношений на основе родительских
% mother(X, Y) означает, что X - мать Y
mother(X, Y) :- parent(X, Y), gender(X, female).

% father(X, Y) означает, что X - отец Y
father(X, Y) :- parent(X, Y), gender(X, male).

% child(X, Y) означает, что X - ребенок Y
child(X, Y) :- parent(Y, X).

% son(X, Y) означает, что X - сын Y
son(X, Y) :- child(X, Y), gender(X, male).

% daughter(X, Y) означает, что X - дочь Y
daughter(X, Y) :- child(X, Y), gender(X, female).

% sibling(X, Y) означает, что X и Y - братья или сестры
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% brother(X, Y) означает, что X - брат Y
brother(X, Y) :- sibling(X, Y), gender(X, male).

% sister(X, Y) означает, что X - сестра Y
sister(X, Y) :- sibling(X, Y), gender(X, female).

% uncle(X, Y) означает, что X - дядя Y
uncle(X, Y) :- parent(Z, Y), brother(X, Z).

% aunt(X, Y) означает, что X - тетя Y
aunt(X, Y) :- parent(Z, Y), sister(X, Z).

% grandparent(X, Y) означает, что X - бабушка/дедушка Y
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% grandfather(X, Y) означает, что X - дедушка Y
grandfather(X, Y) :- grandparent(X, Y), gender(X, male).

% grandmother(X, Y) означает, что X - бабушка Y
grandmother(X, Y) :- grandparent(X, Y), gender(X, female).