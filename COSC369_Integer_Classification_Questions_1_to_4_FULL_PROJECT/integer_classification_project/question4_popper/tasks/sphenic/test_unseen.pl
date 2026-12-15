% Test a previously unseen integer after Popper learning.
:- consult('bk.pl').
:- consult('learned_rule.pl').

run_unseen_test :-
    ( sphenic(105)
      -> writeln('PASS: sphenic(105) is true as expected.')
      ;  writeln('FAIL: learned rule did not classify 105 as expected.')
    ).
