% Test a previously unseen integer after Popper learning.
:- consult('bk.pl').
:- consult('learned_rule.pl').

run_unseen_test :-
    ( semiprime(121)
      -> writeln('PASS: semiprime(121) is true as expected.')
      ;  writeln('FAIL: learned rule did not classify 121 as expected.')
    ).
