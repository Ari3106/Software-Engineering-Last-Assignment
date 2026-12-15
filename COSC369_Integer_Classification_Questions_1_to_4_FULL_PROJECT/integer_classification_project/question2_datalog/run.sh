#!/usr/bin/env bash
set -e
mkdir -p question2_datalog/output
souffle question2_datalog/integer_classifier.dl -D question2_datalog/output
echo "Results written to question2_datalog/output/"
