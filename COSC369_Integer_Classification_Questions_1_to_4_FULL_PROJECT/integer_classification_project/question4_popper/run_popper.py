#!/usr/bin/env python3
"""
Run all three Popper classification tasks.

Current Popper usage:
    uv run popper.py <input-directory>

Example:
    python3 question4_popper/run_popper.py --popper ../Popper/popper.py
"""

from pathlib import Path
import argparse
import re
import subprocess

ROOT = Path(__file__).resolve().parent
TASKS = ROOT / "tasks"
RESULTS = ROOT / "results"

TARGETS = ["semiprime", "sphenic", "prime_power"]


def extract_rules(output, target):
    rules = []
    for raw in output.splitlines():
        line = raw.strip()
        if line.startswith(target + "(") and line.endswith("."):
            rules.append(line)
    return rules


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--popper",
        required=True,
        help="Path to the cloned Popper repository's popper.py file.",
    )
    args = parser.parse_args()

    popper = Path(args.popper).resolve()
    if not popper.exists():
        raise SystemExit(f"Popper file not found: {popper}")

    RESULTS.mkdir(exist_ok=True)

    for target in TARGETS:
        task = TASKS / target
        cmd = ["uv", "run", str(popper), str(task)]

        print("=" * 70)
        print("Running:", " ".join(cmd))
        print("=" * 70)

        proc = subprocess.run(
            cmd,
            text=True,
            capture_output=True,
        )

        full_output = (proc.stdout or "") + ("\n" + proc.stderr if proc.stderr else "")
        print(full_output)

        (RESULTS / f"{target}_popper_output.txt").write_text(
            full_output,
            encoding="utf-8",
        )

        learned = extract_rules(full_output, target)
        if learned:
            (task / "learned_rule.pl").write_text(
                "\n".join(learned) + "\n",
                encoding="utf-8",
            )
            print(f"Saved learned rule to {task / 'learned_rule.pl'}")
        else:
            print(
                f"Could not automatically extract a {target}/1 rule. "
                f"Copy the learned hypothesis from the output into "
                f"{task / 'learned_rule.pl'}."
            )

        print()

    print("After learning, run the unseen tests from each task directory:")
    print("  cd question4_popper/tasks/semiprime && swipl -q -g run_unseen_test -t halt -s test_unseen.pl")
    print("  cd question4_popper/tasks/sphenic && swipl -q -g run_unseen_test -t halt -s test_unseen.pl")
    print("  cd question4_popper/tasks/prime_power && swipl -q -g run_unseen_test -t halt -s test_unseen.pl")


if __name__ == "__main__":
    main()
