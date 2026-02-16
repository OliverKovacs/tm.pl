# tm.pl

A library for working with Turing machines and
finite state machines written in Prolog.

## Note

The same formalisms and notation is used as in _Theoretische Informatik_ by J. Hromkovič.¹

## Examples

Define a TM with $`L(\texttt{tm}) = \{w \in \{0, 1\}^* \colon |w|_0 = 0\}`$.

```prolog
% states Q
q(p0).
q(p1).
q(p2).

% input alphabet Sigma
s(0).
s(1).

% working alphabet Gamma
g(c).           % cent
g(b).           % blank
g(X) :- s(X).   % Sigma subset Gamma

% transition function Delta
d(p0, c, p0, c, r).
d(p0, 1, p0, 1, r).
d(p0, 0, p2, 0, n).
d(p0, b, p1, b, n).

i(p0).              % inital state q_0
a(p1).              % accepting state q_accept
r(p2).              % rejecting state q_reject

% Turing machine
tm(q, s, g, d, i, a, r).
```

Check if a TM accepts or rejects an input word.

```prolog
prolog main.pl
?- tm:rejects(tm3, [c, 1, 1, 0, 1, b]).
   true.

?- tm:accepts(tm3, [c, 1, 1, 0, 1, b]).
    false.
```

Get output of TM.

```prolog
prolog main.pl
?- tm:simulate(tm4, [c, 1, 1, 0, 1, 0, b], _, _, Output).
   Output = [c,0,0,1,0,1|"b"].
```

Enumerate steps from a concrete configuration.

```prolog
prolog main.pl
?- tm:step_star(tm3, [p0, c, 1, 1, 0, 1, b], X).
   X = [p0,c,1,1,0,1|"b"]
;  X = [c,p0,1,1,0,1|"b"]
;  X = [c,1,p0,1,0,1|"b"]
;  X = [c,1,1,p0,0,1|"b"]
;  X = [c,1,1,p2,0,1|"b"]
;  false.
```

Enumerate the language of a finite state machine.

```prolog
?- fsm:lm(m2, X).
   X = [1]
;  X = [0,1]
;  X = [1,0]
;  X = [1,1]
;  X = [0,0,1]
;  X = [0,1,0]
;  X = [0,1,1]
;  ...
```

Construct the product automaton.

```prolog
?- fsm:product(m2, m3, M), fsm:lm(M, X).
   M = partial(prod_or(ex_fsm:q2,ex_fsm:q3),ex_fsm:s,prod_delta(ex_fsm:d2,ex_fsm:d3),prod_tuple(ex_fsm:i2,ex_fsm:i3),prod_tuple(ex_fsm:a2,ex_fsm:a3)), X = [1]
;  ...
```

For further examples see also the test cases.

## Todo

- Better tests.
- Better docs.

## Reference

1. Hromkovič, J. (2014). Theoretische Informatik. Springer Fachmedien Wiesbaden. https://doi.org/10.1007/978-3-658-06433-4.
