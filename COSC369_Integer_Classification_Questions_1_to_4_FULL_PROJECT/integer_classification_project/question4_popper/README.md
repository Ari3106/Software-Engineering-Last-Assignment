# Question 4 - Popper Prolog / Inductive Logic Programming

This question learns rules from examples instead of manually defining the
classification rule.

Three Popper tasks are included:

- `tasks/semiprime/`
- `tasks/sphenic/`
- `tasks/prime_power/`

Each task contains the three files Popper requires:

- `bk.pl` - background knowledge
- `exs.pl` - positive and negative examples
- `bias.pl` - hypothesis space / learning bias

Each task also contains:

- `learned_rule.pl` - filled after running Popper
- `expected_hypothesis.txt` - reference only
- `test_unseen.pl` - tests a held-out integer not used as a training example

## Current Popper setup

Clone the official Popper repository separately, install its requirements,
then run from this project:

```bash
python3 question4_popper/run_popper.py --popper /path/to/Popper/popper.py
```

The runner calls the current Popper command form:

```bash
uv run popper.py <input-directory>
```

It saves the complete console output under `question4_popper/results/`.

## Held-out tests

- Semiprime: 121
- Sphenic: 105
- Prime power: 121

After Popper learns a rule, run the corresponding `test_unseen.pl`.
