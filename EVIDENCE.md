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
- CI diagnosis: - CI diagnosis:
  - Event: Push to the `devops-coursework` branch.
  - Runner: GitHub-hosted Ubuntu runner (`ubuntu-latest`).
  - Job: `tests`.
  - Failed step: Run the tests.
  - Error: The test command exited with code 1 because
    `process_calculation` raised `NotImplementedError`.
  - After implementing the function, the subsequent CI run passed.
- Cause and implementation fix: The process_calculation function  was unfinished and had a placeholder that raised NotImplementedError. I implemented the function to validate the operation and numeric inputs and do the requested calculation by using the existing calculator functions and then return the required success/error tuple, the original failing test was retained and passed after implementation

## 3. Repeatable checks and local hook

- Common check script: [path and invocation used locally and in CI]
- Prerequisites and hook installation: [commands or README reference]
- Blocked commit attempt: [short transcript, base commit and working-tree state]
- Permitted commit after the fix: [short transcript and resulting hash]
- Hook limitations and independent CI checks: [your explanation]

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs
 
- Native normal/mixed runs: I ran python3 batch_runner.py data/normal.csv results.csv on a Ubuntu Linux machine, giving 	6 succeeded, 0 failed, I then ran python3 batch_runner.py data/mixed.csv mixed-results.csv  which gave 8 records processed, 4 succeeded and 4 failed (DIVISION_BY_ZERO, UNKNOWN_OPERATION and two INVALID_NUMBER)
- Container build/run commands and image tag: [README reference or commands]
- Input/output transfer: [how files enter and leave the container]
- Mixed-run interpretation: [summary, one error and later successful records]
- Python version and Docker environment: [what you used]

## 5. Container checks in CI during development

- Checked-out source commit and CI run: [hash, URL and saved file in evidence/]
- Test gate, image build and smoke-test outcomes: [steps and results]
- Smoke fixture and expected-output check: [paths and what is asserted]
- Failure handling: [why failed tests stop the build and wrong output fails CI]

## 6. Reproduction notes

- Checkout tested during development: [commit]
- Documented setup and commands tried: [README reference]
- Outcome and any limitations: [your results]

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
