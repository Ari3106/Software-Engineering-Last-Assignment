# Integer Classification Final Project - Questions 1 through 4

This folder contains the four remaining implementations for the final project.
Question 5 (the syllabus / professor schedule system) is separate and already completed.

## Common dataset

All four implementations use the same 15 integers:

`7, 12, 15, 16, 27, 30, 36, 42, 49, 60, 66, 70, 77, 105, 121`

Shared data files are in `data/`.

## Folder structure

```text
integer_classification_project/
├── README.md
├── data/
│   ├── common_dataset.csv
│   ├── prime_factorization.csv
│   └── expected_classifications.csv
├── question1_prolog/
│   ├── README.md
│   ├── integer_classifier.pl
│   ├── queries.txt
│   └── expected_output.txt
├── question2_datalog/
│   ├── README.md
│   ├── integer_classifier.dl
│   ├── run.sh
│   ├── run.ps1
│   ├── output/
│   │   └── .gitkeep
│   └── expected_output/
│       ├── prime.csv
│       ├── prime_power.csv
│       ├── semiprime.csv
│       ├── sphenic.csv
│       ├── square_free.csv
│       └── classification.csv
├── question3_neo4j/
│   ├── README.md
│   ├── 01_schema.cypher
│   ├── 02_load_data.cypher
│   ├── 03_classify.cypher
│   ├── 04_queries.cypher
│   ├── 05_visualization.cypher
│   └── expected_results.csv
└── question4_popper/
    ├── README.md
    ├── run_popper.py
    ├── results/
    │   └── .gitkeep
    └── tasks/
        ├── semiprime/
        │   ├── bk.pl
        │   ├── exs.pl
        │   ├── bias.pl
        │   ├── learned_rule.pl
        │   ├── expected_hypothesis.txt
        │   └── test_unseen.pl
        ├── sphenic/
        │   └── same file structure
        └── prime_power/
            └── same file structure
```

## Classification definitions used

- **Prime:** one prime factor equal to the integer, exponent 1.
- **Prime power:** one distinct prime factor with exponent at least 2.
- **Semiprime:** exactly two prime factors counting multiplicity.
- **Sphenic:** exactly three distinct prime factors, each exponent 1.
- **Square-free:** no prime factor has exponent greater than 1.

Numbers may belong to more than one classification.

## Important

The `expected_*` files are included so you can compare your real program output.
For screenshots/evidence, run each implementation yourself and capture the actual results.
