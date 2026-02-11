:- module(ex_fsm, [m0/5, m1/5, m2/5, m3/5, m4/5]).

% finite state machine
% QQ    ... set of states
% Sigma ... alphabet
% Delta ... transition function
% I     ... initial state
% A     ... accepting states
% fsm(QQ, Sigma, Delta, I, A).

% alphabet
s(0).
s(1).

% accept nothing
q0(0).
d0(0, 0, 0).
d0(0, 0, 1).
i0(0).
a0(_) :- fail.

% accept everything
q1(0).
d1(0, 0, 0).
d1(0, 0, 1).
i1(0).
a1(0).

% accept iff 3 does not divide |w|_1
q2(0).
q2(1).
q2(2).
d2(0, 0, 0).
d2(0, 1, 1).
d2(1, 1, 0).
d2(1, 2, 1).
d2(2, 2, 0).
d2(2, 0, 1).
i2(0).
a2(1).
a2(2).

% accept iff |w| <= 2
q3(0).
q3(1).
q3(2).
q3(3).
d3(0, 1, 0).
d3(0, 1, 1).
d3(1, 2, 0).
d3(1, 2, 1).
d3(2, 3, 0).
d3(2, 3, 1).
d3(3, 3, 0).
d3(3, 3, 1).
i3(0).
a3(0).
a3(1).
a3(2).

% accept iff |w|_1 odd
q4(0).
q4(1).
d4(0, 0, 0).
d4(0, 1, 1).
d4(1, 1, 0).
d4(1, 0, 1).
i4(0).
a4(1).

m1(ex_fsm:q1, ex_fsm:s, ex_fsm:d1, ex_fsm:i1, ex_fsm:a1).
m0(ex_fsm:q0, ex_fsm:s, ex_fsm:d0, ex_fsm:i0, ex_fsm:a0).
m2(ex_fsm:q2, ex_fsm:s, ex_fsm:d2, ex_fsm:i2, ex_fsm:a2).
m3(ex_fsm:q3, ex_fsm:s, ex_fsm:d3, ex_fsm:i3, ex_fsm:a3).
m4(ex_fsm:q4, ex_fsm:s, ex_fsm:d4, ex_fsm:i4, ex_fsm:a4).
