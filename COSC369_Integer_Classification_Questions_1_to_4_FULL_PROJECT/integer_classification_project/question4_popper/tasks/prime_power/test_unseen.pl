% Test a previously unseen integer after Popper learning.
:- consult('bk.pl').
:- consult('learned_rule.pl').

run_unseen_test :-
    ( prime_power(121)
      -> writeln('PASS: prime_power(121) is true as expected.')
      ;  writeln('FAIL: learned rule did not classify 121 as expected.')
    ).
