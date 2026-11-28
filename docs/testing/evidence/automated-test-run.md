# Automated Test Run Evidence

**Command:** `npm test`  
**Evidence date:** 27 November 2026 (based on the supplied screenshot filenames)  
**Environment visible in evidence:** Windows PowerShell, project directory on drive E:

## Recorded terminal result

- Test suites: **6 passed, 6 total**
- Tests: **31 passed, 31 total**
- Snapshots: **0 total**
- Time: **9.582 s**
- Statement coverage: **35.36%**
- Branch coverage: **20.90%**
- Function coverage: **28.35%**
- Line coverage: **35.30%**

## Screenshot evidence

Two terminal screenshots were supplied in the project conversation:

1. First screenshot: test suite PASS lines, overall totals, and first part of coverage summary.
2. Second screenshot: remaining coverage summary and final Jest totals.

The screenshots are not embedded in this repository commit. Before final submission, copy the two original PNG files into this folder, for example as:

- `automated-test-run-01.png`
- `automated-test-run-02.png`

Do not alter the recorded results. The exact Node.js/npm versions and tested commit SHA were not visible in the captured output.


## Updated regression and database test evidence

[PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) adds regression tests for the three source-confirmed gaps and an isolated MySQL workflow suite. The CI job is configured to run `npm test` and `npm run test:db`.

These are new tests and are not part of the original screenshot evidence. Capture and record their actual CI/local results separately after completion. The original screenshots remain evidence only for the pre-fix baseline of 31 passing tests.


---

## 3. Updated PR #27 CI Evidence — 28 November 2026

**Workflow run:** [46161684598](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46161684598)  
**Commit:** `558bff8f71635c3045bb52caf3bb63ab17f5f1a6`  
**Environment:** Ubuntu 26.04.1, Node.js 22.23.5, npm 10.9.9, MySQL 8.0.46

### Standard automated suite (`npm test`)

- 10 test suites passed, 1 database-only suite skipped by design.
- 38 tests passed, 0 failed.
- 9 database tests are executed by the separate `npm run test:db` command.
- Coverage: 45.66% statements, 29.41% branches, 38.23% functions, 45.64% lines.

### Isolated database suite (`npm run test:db`)

- 1 suite passed.
- 9 tests passed, 0 failed.
- Synthetic pricing rows and test accounts were created only in `parcel_db_test`.
- Tested role access, parcel quote/registration, tracking uniqueness, staff availability/assignment, delivery, failure attempts, returns, public privacy/read-only behavior, concurrent assignment, and a low-load tracking response-time sample.
- SYS-09 sample: 20 sequential tracking requests, p95 4.21 ms in this CI environment.

**Combined result:** 47 tests passed, 0 failed. This CI evidence is on PR #27 and does not mean the fixes are merged to `main`.

The original two Windows screenshots above remain evidence for the earlier 31-test local baseline. CI run evidence is linked above; no CI screenshot is represented as a local Windows test.


---

## 4. Final Windows and PR-branch verification — 28 November 2026

**Verified commit:** [5f92c02](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2)  
**GitHub Actions run:** [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) — completed successfully.

### Local Windows PowerShell results supplied during execution

**Command: `npm run test:db`**
- 1 suite passed; 9 tests passed; 0 failed.
- Isolated database prepared: `parcel_db_test`.
- Synthetic test accounts and synthetic pricing rules seeded in that database only.
- SYS-09 low-load tracking p95: **14.79 ms** for 20 sequential requests.
- Execution time: 4.207 seconds.

**Command: `npm test`**
- 10 suites passed; 1 database-only suite skipped by design.
- 38 tests passed; 9 database tests skipped by design; 0 failures.
- Execution time: 6.262 seconds.
- Coverage: 45.86% statements, 31.04% branches, 38.23% functions, 45.84% lines.

**Command: `git diff --check`**
- Passed with no output/errors.

The two local command outputs were supplied as terminal text in the project conversation. They are recorded here as execution-log evidence; no local screenshot file is claimed to be committed by this entry.

### GitHub Actions confirmation

Run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) for commit `5f92c029a54cc81d508297afbd07d58a9cb219d2` completed successfully. The job steps for both `npm test` and `npm run test:db` passed.

**Interpretation:** 38 regular tests + 9 separate database-backed tests = 47 passing test executions and 0 failures. The response-time sample is not a full load test. These records do not replace human UAT or browser/viewport screenshots.


---

## Post-merge status — 28 November 2026

PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) was merged into `main` on 28 November 2026. Merge commit: [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1). The three linked defect issues #22 (username login), #23 (staff availability enforcement), and #24 (return completion timestamp) were automatically closed as completed by the merge.

The final PR-branch local verification recorded 38/38 regular tests and 9/9 isolated database integration tests passing; GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) completed successfully for code commit [`5f92c02`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2). These results are pre-merge local/CI evidence. A post-merge local verification on `main` should still be recorded.

**Deliverable 6 umbrella acceptance remains open:** do not change UAT-01 through UAT-07 from Not Run / Pending until actual manual UI outcomes, participant/reviewer names, dates, acceptance decisions, and screenshot evidence are recorded. Browser/viewport inspection and remaining database-outage, broader load/concurrency, and security/input checks also remain pending or must be documented as not run with an agreed reason.

---

## 5. Final post-merge evidence — 28 November 2026

**Merged code commit:** [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1)  
**Post-merge Actions run:** [46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887) — successful.

The Actions job log confirms:
- `npm test`: 10 suites passed; 38 tests passed; the database-only suite's 9 tests were skipped in this command by design; 0 failures.
- `npm run test:db`: 1 suite passed; 9 tests passed; 0 failures.
- Combined: **47 passing test executions, 0 failures**.
- The isolated MySQL test runner prepared `parcel_db_test` and seeded synthetic test-only accounts and pricing rules.
- SYS-09 low-load tracking sample: **3.32 ms p95 over 20 sequential requests** in the CI environment.

The project owner also confirmed that the planned checks were rerun on merged `main` and passed. The local pre-merge Windows terminal outputs are recorded in the prior section. No local screenshot is claimed by this record. The UAT screenshot files are to be attached under this evidence folder as supplementary artifacts.

This evidence is not a full stress/load test; it documents the specific automated workflow executed by the CI job.
