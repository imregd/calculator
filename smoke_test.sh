#!/bin/bash

set -e

docker run --rm -v .:/app calculator:1.0 \
    python batch_runner.py data/smoke.csv results-smoke.csv

diff -u --strip-trailing-cr data/smoke_expected.csv results-smoke.csv

echo "Smoke test passed."