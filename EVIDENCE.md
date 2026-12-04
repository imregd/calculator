# Coursework evidence

Use these headings to organise your own results and explanations. Replace
bracketed prompts and remove unused prompts. Supplied headings are permitted
reuse; the evidence and explanation must be your own. Refer to short saved
logs rather than pasting entire CI logs.

Staff will not open your private GitHub repository. Save PR pages and CI
runs as PDFs or screenshots, with short log excerpts, in `evidence/` and
give their paths below alongside the URLs.

Complete and commit this file with your other documentation before the final
release checks. Record the final release hash, CI run and fresh-checkout outcome
in the separately submitted `SUBMISSION.txt`, outside the repository, and
submit the final CI run as a separate PDF or screenshot.

## 1. Starting point and Git review

- Starting commit: 6e81effd9dafd47e23fb060f6e6e9a61fb790c82
- Reused lab files, tests and examples: calculator.py, test_calculator.py, check.sh, run.sh
- Feature branch and PR: devops-coursework, https://github.com/imregd/calculator/pull/3, "evidence\save_feature_branch_pr.png"
- Self-review: I reviewed the diff (files changed) and ensured the yaml file was correct, the tests covered valid and invalid test cases and that the functions matched what the brief requests. I did notice a file called -f that contained random git information, so I deleted it as it was not needed. After reviewing the diff I proceeded to merge the pull request into the main branch

## 2. Test failure, diagnosis and fix

Plan this before fixing the chosen missing requirement or defect. An initially
missing feature is acceptable; retain the test in the final suite.

- Requirement and retained test: R5, test_process_calculation in test_batch_calculator.py. The test checks that adding 2 and 3 returns a successful result of 5 with an empty error code.

- Expected result and actual failure: expected result was ("OK", 5, ""), though it failed due to process_calculation throwing NotImplementedError. Local test gave 1 failed and 6 succeeded
- Before/fix commits: Before: `ca15a327730de90eb6302067e07c61589c52de82`. Fix: `0debc79c9467f6079133ee9f1de141611c21ce25`.
- Failing/passing local runs: - `python3 -m pytest -v`. Failing output: `evidence/local-before.txt`. Passing output: `evidence/local-after.txt`.
- Failing/passing CI runs:
  - Failing: https://github.com/imregd/calculator/actions/runs/45298824951
    - Commit: `ca15a327730de90eb6302067e07c61589c52de82`
    - Saved screenshot: `evidence/CI_evidence_fail_not_Implemented.png`
  - Passing: https://github.com/imregd/calculator/actions/runs/45514706225
    - Commit: `0debc79c9467f6079133ee9f1de141611c21ce25`
    - Saved screenshot: `evidence/successful_CI_push_batch_tests.png`
- CI diagnosis:
  - Event: Push to the `devops-coursework` branch.
  - Runner: GitHub-hosted Ubuntu runner (`ubuntu-latest`).
  - Job: `tests`.
  - Failed step: Run the tests.
  - Error: The test command exited with code 1 because
    `process_calculation` raised `NotImplementedError`.
  - After implementing the function, the subsequent CI run passed.
- Cause and implementation fix: The process_calculation function  was unfinished and had a placeholder that raised NotImplementedError. I implemented the function to validate the operation and numeric inputs and do the requested calculation by using the existing calculator functions and then return the required success/error tuple, the original failing test was retained and passed after implementation

## 3. Repeatable checks and local hook


- Common check script: check.sh executed locally using ./check.sh and by github actions using same command
- Prerequisites and hook installation: python3 and development dependencies in requirements-dev.txt. Tracked hook is stored at hooks/pre-commit. On a fresh checkout, install it using git config core.hooksPath hooks (hooks needs executable permission)
- Blocked commit attempt: base commit: d03bd22d7629d5fd7e50ef08a3ece8f1598aa92f (created no commit as hook prevented commit), changed test_calculator.py add test to an incorrect value (6) and staged the file, then i tried to commit and check.sh executed but 1 test failed and git rejected the commit (evidence in evidence/pre-commit-fail.txt)
- Permitted commit after the fix: restored original value, hook ran and all tests passed (evidence in evidence/pre-commit-pass.txt), commit: e229946f1fdaf2f96030e1d2b68a6330ce88f0e0
- Hook limitations and independent CI checks: local hook helps prevent accidental commits with failing tests but must be installed manually via git config core.hooksPath hooks, and github actions independently runs check.sh on pushes and pull requests so there is still safe guards in place if local hook is bypassed.

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.












## 4. Native and container batch runs
 
- Native normal/mixed runs: I ran python3 batch_runner.py data/normal.csv results.csv on a Ubuntu Linux machine, giving 	6 succeeded, 0 failed, I then ran python3 batch_runner.py data/mixed.csv mixed-results.csv  which gave 8 records processed, 4 succeeded and 4 failed (DIVISION_BY_ZERO, UNKNOWN_OPERATION and two INVALID_NUMBER)
- Container build/run commands and image tag: built image using podman build -t calculator:1.0 . the image uses python 3.12-slim,.  ran the normal dataset using podman run --rm -v .:/app calculator:1.0 python batch_runner.py data/normal.csv results-docker.csv and the mixed dataset using podman run --rm -v .:/app calculator:1.0 python batch_runner.py data/mixed.csv results-docker-mixed.csv.
- Input/output transfer: project directory mounted into container at /app using -v .:/app, this allowed container to access input CSV files and write generated output csv files to the host machine, output files remained accessible when container was done.
- Mixed-run interpretation: both native and mixed runs processed all 8 records, with 4 successful and 4 failed (normal supported failures, see native normal/mixed runs). Records after failures were still processed successfully.
- Python version and Docker environment: environment used python 3.12.3 on ubuntu linux, container used python 3.12.3-slim and was built and run using podman 4.9.3.




## 5. Container checks in CI during development

- Checked-out source commit and CI run:  11d24aea504e0141a609432e1a2abb576e838a01, CI RUN: https://github.com/imregd/calculator/actions/runs/46932725750, screenshot: evidence/CI_smoke_test_pass.png
- Test gate, image build and smoke-test outcomes: tests job ran first and passed,  the container job then built the image using docker build -t calculator:1.0 . the smoke test then ran successfully using the image
- Smoke fixture and expected-output check: data/smoke.csv contains four test records, data/smoke_expected.csv contains expected results, smoke_test.sh runs batch calculator inside container and compares the output against the expected csv using diff -u --strip-trailing-cr
short log extract:
Processed 4 records: 4 succeeded, 0 failed.
Smoke test passed.
- Failure handling: container job uses needs: tests so it only ever runs if the tests job passes, the smoke_test.sh script uses set -e which stops if the container command fails, the diff command can return non zero exit status causing CI to fail

## 6. Reproduction notes

- Checkout tested during development: devops-coursework branch, fresh clone. Commit: 5fd56c85bcabd14d7811cf887923056d82c82b76
- Documented setup and commands tried: followed setup, interactive calculator, batch calculator, automated testing and container instructions in README.md
- Outcome and any limitations: automated tests passed. However the interactive calculator initially failed due to executable permissions (run.sh), fixed and verified from fresh checkout (commit: 22f001c786748f8049c55f6690efcb2001b764b0), same with pre commit hook too (commit: 5fd56c85bcabd14d7811cf887923056d82c82b76). Batch processing, container image building/execution, smoke test and pre-commit hook all completed successfully

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
