# Question 1 - Prolog

This folder implements integer classification from prime-factorization facts.

## Run

From the project root:

```bash
swipl
```

Then:

```prolog
consult('question1_prolog/integer_classifier.pl').
run_tests.
```

The rules classify the 15 common test integers as prime, prime power, semiprime,
sphenic, and square-free. One integer may belong to more than one class.
