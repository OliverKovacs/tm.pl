:- module(test_fsm, []).

:- begin_tests(trivial).
:- use_module('fsm.pl').
:- use_module('example/fsm.pl').

test(empty_0) :- \+ fsm:lm(m0, []).
test(empty_1) :-    fsm:lm(m1, []).
test(empty_2) :- \+ fsm:lm(m2, []).
test(empty_3) :-    fsm:lm(m3, []).
test(empty_4) :- \+ fsm:lm(m4, []).
test(one_0) :- \+ fsm:lm(m0, [1]).
test(one_1) :- fsm:lm(m1, [1]).
test(one_2) :- fsm:lm(m2, [1]).
test(one_3) :- fsm:lm(m3, [1]).
test(one_4) :- fsm:lm(m4, [1]).
test(oo_0) :- \+ fsm:lm(m0, [1,1]).
test(oo_1) :- fsm:lm(m1, [1,1]).
test(oo_2) :- fsm:lm(m2, [1,1]).
test(oo_3) :- fsm:lm(m3, [1,1]).
test(oo_4) :- \+ fsm:lm(m4, [1,1]).
test(ooo_0) :- \+ fsm:lm(m0, [1,1,1]).
test(ooo_1) :- fsm:lm(m1, [1,1,1]).
test(ooo_2) :- \+ fsm:lm(m2, [1,1,1]).
test(ooo_3) :- \+ fsm:lm(m3, [1,1,1]).
test(ooo_4) :- fsm:lm(m4, [1,1,1]).

:- end_tests(trivial).

:- begin_tests(product).
:- use_module('fsm.pl').
:- use_module('example/fsm.pl').

test(prod_1) :- fsm:product(m3, m4, M), fsm:lm(M, [1]).
test(prod_2) :- fsm:product(m3, m4, M), \+ fsm:lm(M, [1,1,1]).

:- end_tests(product).

