:- module(tm, []).

:- use_module(library(lists)).
:- use_module('example/tm.pl').

calc_move(Idx, Idx, n).

calc_move(Idx1, Idx2, r) :-
    Idx2 is Idx1 + 1.

calc_move(Idx1, Idx2, l) :-
    Idx2 is Idx1 - 1.

config_build_impl(T, [Q | Sub], Q, 0, Sub) :-
    call(T, QQ, _, _, _, _, _, _),
    call(QQ, Q).

config_build_impl(T, [Char | ConfigR], Q, Index, [Char | TapeR]) :-
    config_build_impl(T, ConfigR, Q, N, TapeR),
    call(T, _, _, Gamma, _, _, _, _),
    call(Gamma, Char),
    Index is N + 1.

config_build(T, Config, Q, Index, Tape) :-
    once(config_build_impl(T, Config, Q, Index, Tape)).

config_halted(T, Config) :-
    config_build(T, Config, Q, _, _),
    call(T, _, _, _, _, _, A, R),
    once((call(A, Q); call(R, Q))).

tape_delta(T, Q, P, Move, 0, [Char1 | Tail], [Char2 | Tail]) :-
    call(T, _, _, _, Delta, _, _, _),
    call(Delta, Q, Char1, P, Char2, Move).

tape_delta(T, Q, P, Move, Idx, [Char | Rs1], [Char | Rs2]) :-
    tape_delta(T, Q, P, Move, N, Rs1, Rs2),
    Idx is N + 1.

step_strict(T, Config1, Config2) :-
    config_build(T, Config1, Q, Idx1, Tape1),
    tape_delta(T, Q, P, Move, Idx1, Tape1, Tape2),
    calc_move(Idx1, Idx2, Move),
    config_build(T, Config2, P, Idx2, Tape2), !.

step(T, Config1, Config2) :-
    step_strict(T, Config1, Config2).

step(T, Config, Config) :-
    config_halted(T, Config), !.

step_star(_, Config, Config).
step_star(T, Config1, Config2) :-
    step_strict(T, Config1, Tmp),
    step_star(T, Tmp, Config2).

step_star_greedy(T, Config, Config) :-
    config_halted(T, Config), !.

step_star_greedy(T, Config1, Config2) :-
    step_strict(T, Config1, Tmp),
    step_star_greedy(T, Tmp, Config2).

simulate(T, Tape, P, Index, Output) :-
    call(T, _, _, _, _, I, _, _),
    call(I, Q),
    config_build(T, Config1, Q, 0, Tape),
    step_star_greedy(T, Config1, Config2),
    config_build(T, Config2, P, Index, Output).

cent(c).
blank(b).

tape(Input, Tape) :-
    cent(C),
    blank(B),
    append([C | Input], [B], Tape).

accepts(T, Input) :-
    tape(Input, Tape),
    simulate(T, Tape, Q, _, _),
    call(T, _, _, _, _, _, A, _),
    call(A, Q).

rejects(T, Input) :-
    tape(Input, Tape),
    simulate(T, Tape, Q, _, _),
    call(T, _, _, _, _, _, _, R),
    call(R, Q).

halts(T, Input) :-
    tape(Input, Tape),
    simulate(T, Tape, Q, _, _),
    call(T, _, _, _, _, _, A, R),
    once((call(A, Q); call(R, Q))).
