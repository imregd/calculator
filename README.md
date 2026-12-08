## Calculator

this is a calculator app that performs arithmetic calculations based on the user's input

It is a Python 3 calculator used from the terminal (CLI), built step by step in SCCM4910

## What it will do
add, subtract, multiply and divide two numbers and then display the result

## How to run it

```bash
./run.sh
```
enter first number, operator (+ - * /), then second number.
The program prints Result: followed by the answer.


sample test:
```text
6
*
7
```
this should give 42


## Running batch calculator

run batch calculator with an input CSV file:

```bash
python3 batch_runner.py data/normal.csv results.csv

python3 batch_runner.py data/mixed.csv mixed-results.csv
```

the results are written to results.csv in this case


## Acceptance Criteria

the batch calculator shall perform arithmetic calculations, specifically: Addition, Subtraction, Multiplication and Division

the batch calculator shall handle valid inputs

the batch calculator should return suitable error messages

the batch calculator shall handle division by zero

## Prerequisites

Python 3
test dependancy using requirements-dev.txt which can be installed via (only if outside lancaster lab/pc):

```bash
pip install -r requirements-dev.txt
```


Docker or podman for containers
sccm 4910 environment activation command: 

```bash
source /opt/python-venv/sccm-4910/bin/activate
```
```bash
python3 -m pytest --version
```

ensure it prints out a version

## Automated tests

run the check script:

```bash
./check.sh
```

for automated tests

to enable the local pre-commit hook:

```bash
git config core.hooksPath hooks
```

make sure your hook has executable permissions:

```bash
chmod +x hooks/pre-commit
```


## Running with docker

build image:

```bash
docker build -t calculator:1.0 .
```



run batch calculator inside container:

```bash
docker run  --rm -v .:/app calculator:1.0 python batch_runner.py data/normal.csv results.csv
```

## Running smoke tests

run:

```bash
./smoke_test.sh
```


## Versions used

Python: 3.12.3
pytest: 9.1.1
OS: Ubuntu Linux
Container tool: Docker (podman emulated 4.9.3)
Container base image: python:3.12-slim

## Release Notes

## Version 1.0

- Completed batch calculation functioncality supporting addition, subtraction, multiplication and division
- Added input validation and error handling
- Added automated tests using pytest
- Added a pre-commit hook and GitHub Actions CI workflow
- Added Docker support for running batch calculations
- Added a container smoke test to verify expected output in CI