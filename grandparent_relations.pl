% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则（祖父或祖母）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性
male(tom).
male(bob).
male(jim).

% 定义女性
female(liz).
female(ann).
female(pat).