% ============================================================
% Question 1 - Integer Classification Using Prolog
% factor(Integer, PrimeFactor, Exponent).
% ============================================================

:- use_module(library(aggregate)).

candidate(7).
candidate(12).
candidate(15).
candidate(16).
candidate(27).
candidate(30).
candidate(36).
candidate(42).
candidate(49).
candidate(60).
candidate(66).
candidate(70).
candidate(77).
candidate(105).
candidate(121).

factor(7,7,1).
factor(12,2,2).
factor(12,3,1).
factor(15,3,1).
factor(15,5,1).
factor(16,2,4).
factor(27,3,3).
factor(30,2,1).
factor(30,3,1).
factor(30,5,1).
factor(36,2,2).
factor(36,3,2).
factor(42,2,1).
factor(42,3,1).
factor(42,7,1).
factor(49,7,2).
factor(60,2,2).
factor(60,3,1).
factor(60,5,1).
factor(66,2,1).
factor(66,3,1).
factor(66,11,1).
factor(70,2,1).
factor(70,5,1).
factor(70,7,1).
factor(77,7,1).
factor(77,11,1).
factor(105,3,1).
factor(105,5,1).
factor(105,7,1).
factor(121,11,2).

distinct_factor_count(N, Count) :-
    findall(P, factor(N,P,_), Factors),
    sort(Factors, Unique),
    length(Unique, Count).

total_factor_multiplicity(N, Total) :-
    aggregate_all(sum(E), factor(N,_,E), Total).

has_repeated_prime_factor(N) :-
    factor(N,_,E),
    E > 1.

prime(N) :-
    candidate(N),
    distinct_factor_count(N,1),
    factor(N,N,1).

prime_power(N) :-
    candidate(N),
    distinct_factor_count(N,1),
    factor(N,_,E),
    E >= 2.

semiprime(N) :-
    candidate(N),
    total_factor_multiplicity(N,2).

square_free(N) :-
    candidate(N),
    \+ has_repeated_prime_factor(N).

sphenic(N) :-
    candidate(N),
    distinct_factor_count(N,3),
    square_free(N).

classify(N, prime) :- prime(N).
classify(N, prime_power) :- prime_power(N).
classify(N, semiprime) :- semiprime(N).
classify(N, sphenic) :- sphenic(N).
classify(N, square_free) :- square_free(N).

classifications(N, Classes) :-
    findall(Class, classify(N,Class), Classes).

show_classification(N) :-
    classifications(N, Classes),
    ( Classes = [] -> Display = [none_of_selected_classes] ; Display = Classes ),
    format('~w -> ~w~n', [N,Display]).

run_tests :-
    forall(candidate(N), show_classification(N)).
