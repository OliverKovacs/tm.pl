:- module(test_tm, []).

% todo improve test names

:- begin_tests(cfgbld).
:- use_module('tm.pl').
:- use_module('example/tm.pl').

test(config_decomp_1) :- tm:config_build(tm3, [s0], Q, I, T), assertion(Q = s0), assertion(I = 0), assertion(T = []).
test(config_decomp_2) :- tm:config_build(tm3, [s0, 0], Q, I, T), assertion(Q = s0), assertion(I = 0), assertion(T = [0]).
test(config_decomp_3) :- tm:config_build(tm3, [1, s0], Q, I, T), assertion(Q = s0), assertion(I = 1), assertion(T = [1]).
test(config_decomp_4) :- tm:config_build(tm3, [0, s0, 1], Q, I, T), assertion(Q = s0), assertion(I = 1), assertion(T = [0, 1]).
test(config_decomp_4) :- tm:config_build(tm3, [0, s0, 1], Q, I, T), assertion(Q = s0), assertion(I = 1), assertion(T = [0, 1]).
test(config_decomp_5) :- tm:config_build(tm3, [0, 1, 0, 1, s0, 1, 0, 1, 0], Q, I, T), assertion(Q = s0), assertion(I = 4), assertion(T = [0, 1, 0, 1, 1, 0, 1, 0]).

test(config_comp_1) :- tm:config_build(tm3, C, s0, 0, []), assertion(C = [s0]).
test(config_comp_2) :- tm:config_build(tm3, C, s0, 0, [0]), assertion(C = [s0, 0]).
test(config_comp_3) :- tm:config_build(tm3, C, s0, 1, [1]), assertion(C = [1, s0]).
test(config_comp_4) :- tm:config_build(tm3, C, s0, 1, [0, 1]), assertion(C = [0, s0, 1]).
test(config_comp_5) :- tm:config_build(tm3, C, s0, 4, [0, 1, 0, 1, 1, 0, 1, 0]), assertion(C = [0, 1, 0, 1, s0, 1, 0, 1, 0]).

test(custom) :- tm:config_build(tm3, C, s0, 2, [c,1,1,0,1|"b"]), assertion(C = [c, 1, s0, 1, 0, 1|"b"]).

:- end_tests(cfgbld).

:- begin_tests(halting).
:- use_module('tm.pl').
:- use_module('example/tm.pl').

test(empty_0) :- tm:halts(tm0, []).
test(empty_1) :- tm:halts(tm1, []).
test(empty_3) :- tm:halts(tm3, []).
test(empty_4) :- tm:halts(tm4, []).

:- end_tests(halting).

:- begin_tests(accept_reject).
:- use_module('tm.pl').
:- use_module('example/tm.pl').

test(empty_0) :- tm:rejects(tm0, []).
test(empty_1) :- tm:accepts(tm1, []).
test(empty_2) :- Time = 0.1, catch((call_with_time_limit(Time, tm:halts(tm2, [])), fail), time_limit_exceeded, true).
test(empty_3) :- tm:accepts(tm3, []).
test(empty_4) :- tm:accepts(tm4, []).
test(ooo_0) :-   tm:rejects(tm0, [1,1,1]).
test(ooo_1) :-   tm:accepts(tm1, [1,1,1]).
test(ooo_2) :-   Time = 0.1, catch((call_with_time_limit(Time, tm:halts(tm2, [0, 0, 0])), fail), time_limit_exceeded, true).
test(ooo_3) :-   tm:accepts(tm3, [1,1,1]).
test(ooo_4) :-   tm:accepts(tm4, [1,1,1]).
test(tm3_0) :-   tm:accepts(tm3, [1,1,1,1,1]).
test(tm3_1) :-   tm:rejects(tm3, [1,1,0,1,1]).
test(tm3_2) :-   tm:rejects(tm3, [1,1,1,1,0]).
test(tm3_3) :-   tm:rejects(tm3, [0,0,0,0,0]).

:- end_tests(accept_reject).

:- begin_tests(computation).


test(comp1) :- tm:simulate(tm4, [c, b], _, _, Tape), assertion(Tape = [c, b]).
test(comp2) :- tm:simulate(tm4, [c, 1, 0, 1, b], _, _, Tape), assertion(Tape = [c, 0, 1, 0, b]).
test(comp3) :- tm:simulate(tm3, [c, 1, 0, 1, b], _, _, Tape), assertion(Tape = [c, 1, 0, 1, b]).

:- end_tests(computation).
