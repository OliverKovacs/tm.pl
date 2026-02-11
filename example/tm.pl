:- module(ex_tm, [tm0/7, tm1/7, tm2/7, tm3/7, tm4/7]).

% Turing machine
% QQ    ... set of states
% Sigma ... input alphabet
% Gamma ... working alphabet
% Delta ... transition function
% I     ... initial state
% A     ... accepting state
% R     ... rejecting state
% tm(QQ, Sigma, Gamma, Delta, I, A, R).

% input alphabet
s(0).
s(1).

% working alphabet
g(c).           % cent
g(b).           % blank
g(X) :- s(X).   % sigma subset gamma

% accepts nothing
q0(p0).
d0(_, _, _, _, _) :- fail.
i0(p0).
a0(_) :- fail.
r0(p0).

% accepts everything
q1(p0).
d1(_, _, _, _, _) :- fail.
i1(p0).
a1(p0).
r1(_) :- fail.

% does not halt
q2(p0).
q2(p1).
d2(p0, _, p1, c, r).
d2(p1, _, p0, 0, l).
i2(p0).
a2(_) :- fail.
r2(_) :- fail.

% accept iff input contains only 1s, reject otherwise
q3(p0).
q3(p1).
q3(p2).
d3(p0, c, p0, c, r).
d3(p0, 1, p0, 1, r).
d3(p0, 0, p2, 0, n).
d3(p0, b, p1, b, n).
i3(p0).
a3(p1).
r3(p2).

% calculate bitwise not of input an accept
q4(p0).
q4(p1).
d4(p0, c, p0, c, r).
d4(p0, 1, p0, 0, r).
d4(p0, 0, p0, 1, r).
d4(p0, b, p1, b, n).
i4(p0).
a4(p1).
r4(_) :- fail.

tm0(ex_tm:q0, ex_tm:s, ex_tm:g, ex_tm:d0, ex_tm:i0, ex_tm:a0, ex_tm:r0).
tm1(ex_tm:q1, ex_tm:s, ex_tm:g, ex_tm:d1, ex_tm:i1, ex_tm:a1, ex_tm:r1).
tm2(ex_tm:q2, ex_tm:s, ex_tm:g, ex_tm:d2, ex_tm:i2, ex_tm:a2, ex_tm:r2).
tm3(ex_tm:q3, ex_tm:s, ex_tm:g, ex_tm:d3, ex_tm:i3, ex_tm:a3, ex_tm:r3).
tm4(ex_tm:q4, ex_tm:s, ex_tm:g, ex_tm:d4, ex_tm:i4, ex_tm:a4, ex_tm:r4).
