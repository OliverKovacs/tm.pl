:- module(fsm, []).

:- use_module(library(lists)).
:- use_module('example/fsm.pl').

% (Q, W) ⊢_M (P, V)
step(M, Q, W, P, V) :-
    W = [F | V],
    call(M, _, _, Delta, _, _),
    call(Delta, Q, P, F).

% (Q, W) ⊢_M^* (P, epsilon)
step_star_strict(_M, Q, [], Q, []) :- !.
step_star_strict(M, Q, W, P, []) :-
    step(M, Q, W, R, U),
    step_star_strict(M, R, U, P, []).

% (Q, W) ⊢_M^* (P, V)
step_star(_M, Q, W, Q, W).
step_star(M, Q, W, P, V) :-
    step_star(M, Q, U, P, []),
    append(U, V, W).

compute(M, W, P) :-
    call(M, _, _, _, I, _),
    call(I, Q),
    step_star_strict(M, Q, W, P, []).

% W in L(M)
lm(M, W) :-
    call(M, _, Sigma, _, _, A),
    word(Sigma, W),
    compute(M, W, P),
    call(A, P).

% natural numbers
nat(0).
nat(N) :-
    nat(M),
    N is M + 1.

% W in Sigma^*
word(Sigma, W) :-
    nat(N),
    length(W, N),
    maplist(Sigma, W).

% M is product automaton of M1, M2
product(M1, M2, M) :-
    call(M1, QQ1, Sigma, Delta1, I1, A1),
    call(M2, QQ2, Sigma, Delta2, I2, A2),
    M = partial(
        prod_or(QQ1, QQ2),
        Sigma,
        prod_delta(Delta1, Delta2),
        prod_tuple(I1, I2),
        prod_tuple(A1, A2)
    ).

% abuse partial application to create "closure"
partial(QQ, Sigma, Delta, I, A, QQ, Sigma, Delta, I, A).

prod_or(Pred1, Pred2, X) :-
    setof(X, (call(Pred1, X); call(Pred2, X)), Xs),     % todo maybe improve
    member(X, Xs).

prod_tuple(Pred1, Pred2, [X1, X2]) :-
    call(Pred1, X1),
    call(Pred2, X2).

prod_delta(Delta1, Delta2, [Q1, Q2], [P1, P2], C) :-
    call(Delta1, Q1, P1, C),
    call(Delta2, Q2, P2, C).
