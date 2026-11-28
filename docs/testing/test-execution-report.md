# ParcelTrack Test Execution Report

**Project:** Parcel Dispatch and Tracking System (ParcelTrack)  
**Deliverable:** 6 — Test Execution and Defect Report  
**Execution type:** Automated unit and HTTP integration/smoke tests  
**Execution date:** 27 November 2026 (based on the supplied evidence filenames)  
**Execution status:** Original local baseline and updated PR-branch CI suites passed; UAT and remaining manual/non-functional validation remain pending

## 1. Execution Environment

| Field | Recorded value |
|---|---|
| Operating environment | Windows PowerShell |
| Project directory | `E:\universityMaterial\5thSemester\SoftwareQualityEngineering\Project\Parcel-Dispatch-and-Tracking-System` |
| Command | `npm test` |
| Test runner | Jest (repository-configured command) |
| HTTP test library | Supertest |
| Node.js version | Not shown in captured terminal output |
| npm version | Not shown in captured terminal output |
| Database-backed test environment | Not evidenced in this run |
| Exact commit under test | Not captured at execution time |

The report records only the output visible in the supplied terminal screenshots. Runtime and package versions, database state, and the exact tested commit were not present in the evidence and are therefore not inferred.

## 2. Execution Summary

| Metric | Result |
|---|---:|
| Test suites passed | 6 |
| Test suites failed | 0 |
| Total tests | 31 |
| Tests passed | 31 |
| Tests failed | 0 |
| Snapshots | 0 |
| Execution time | 9.582 seconds |

**Result:** All 31 automated tests passed in the captured run. No automated assertion failure was reported.

## 3. Test Suite Results

| Test file | Tests reported by suite | Result |
|---|---:|---|
| `test/unit/chargeCalculator.test.js` | 5 | Passed |
| `test/unit/statusMachine.test.js` | 5 | Passed |
| `test/unit/validators.test.js` | 7 | Passed |
| `test/unit/trackingNumber.test.js` | 3 | Passed |
| `test/app.test.js` | 4 | Passed |
| `test/integration/app.integration.test.js` | 7 | Passed |
| **Total** | **31** | **31 passed** |

The integration suite includes a parameterized unauthenticated-route check for three protected paths. Jest reports those parameterized cases individually, which contributes to the seven tests in that suite.

## 4. Automated Test Case Results

### 4.1 Unit tests

| Automated test IDs | Area | Actual result | Status |
|---|---|---|---|
| UT-001 to UT-005 | Charge calculation, rounding, invalid weight/distance, missing/invalid pricing configuration | All assertions passed | Pass |
| UT-006 to UT-010 | Permitted/forbidden status transitions and terminal/unknown statuses | All assertions passed | Pass |
| UT-011 to UT-013 | Tracking-number formatting and parcel ID validation | All assertions passed | Pass |
| UT-014 to UT-019 | Parcel validation, required fields, contact boundaries, weight/distance and delivery type | All assertions passed | Pass |
| Unnumbered helper check in `validators.test.js` | `isNonEmpty` accepts non-blank strings and rejects blank/null values | Assertion passed | Pass |

### 4.2 HTTP integration and application smoke tests

| Automated test | Actual result | Status |
|---|---|---|
| IT-001 — render staff login page | HTTP 200; expected page text present | Pass |
| IT-002 — render public tracking page without authentication | HTTP 200; expected page text present | Pass |
| IT-003 — reject malformed tracking number | HTTP 400; expected validation message present | Pass |
| IT-004 — protect `/admin/dashboard`, `/parcels`, and `/staff` | All three unauthenticated requests redirected to `/login` | Pass |
| IT-005 — unauthenticated logout | Request redirected to `/login` | Pass |
| SMK-001 — health endpoint | `GET /health` returned HTTP 200 and status `ok` | Pass |
| SMK-002 — home page | `GET /` returned HTTP 200 and expected page text | Pass |
| SMK-003 and SMK-004 — unknown route handling | Unknown-route checks returned HTTP 404 | Pass |

## 5. Code Coverage

| Coverage metric | Result |
|---|---:|
| Statements | 35.36% |
| Branches | 20.90% |
| Functions | 28.35% |
| Lines | 35.30% |

Selected coverage observations from the captured report:

| Source area | Statements | Branches | Functions | Lines |
|---|---:|---:|---:|---:|
| `src/app.js` | 80.48% | 21.42% | 66.66% | 80.48% |
| `src/controllers` | 15.97% | 4.46% | 8.33% | 16.07% |
| `src/middleware` | 37.50% | 33.33% | 75.00% | 37.50% |
| `src/repositories` | 7.69% | 0.00% | 0.00% | 7.69% |
| `src/routes` | 100.00% | 100.00% | 100.00% | 100.00% |
| `src/services` | 98.07% | 97.61% | 100.00% | 98.03% |

Coverage indicates that the tested service logic and route definitions are covered well, but large parts of the application remain untested. In particular, controller and repository coverage is low. A passing test run does not mean every source path or SRS requirement has been verified.

## 6. Test Case Interpretation

The automated results support the specific unit and HTTP checks listed above. They do not complete the corresponding end-to-end workflows.

- Unit-level validation results do not prove that parcel registration through the browser and database succeeds.
- Charge-calculator tests do not prove that pricing rows are seeded or that quote/registration database flows work.
- Status-machine tests do not prove that controller authorization, database updates, or shipment-history persistence work.
- Rendering the public tracking page does not prove that a real parcel lookup and privacy review succeeds.
- Redirecting unauthenticated routes does not prove every cross-role authorization scenario.
- No full system workflow, live MySQL repository test, performance/concurrency test, browser compatibility test, or UAT sign-off is included in this run.

See the automated execution overlay in `test-scenarios-and-cases.md` for the test-case-level mapping. System testing and UAT statuses remain pending.

## 7. Defects and Follow-up

- Automated test failures in this run: **0**.
- Runtime defects confirmed by these automated test results: **0**.
- Known implementation gaps carried forward from Deliverable 5 source review are recorded separately in `defect-log.md`. They were not reproduced by this automated run.
- Low coverage is a testing gap and not, by itself, a confirmed application defect.

## 8. Evidence

The captured terminal output is represented by the evidence record in `evidence/automated-test-run.md`. The two original screenshots were supplied in the project conversation. They should also be copied into `docs/testing/evidence/` in the repository before final submission if image evidence is required as committed project material.

## 9. Conclusion

The captured automated run is successful: **6 of 6 suites and 31 of 31 tests passed**. The global line coverage is **35.30%**, so additional controller, repository, database, system, security, performance, and UAT testing is still required. Deliverable 6 must not be considered fully complete until those remaining tests are executed or explicitly marked blocked/not run with reasons.


---

## 10. Follow-up Fix Branch and New Test Run

After the original 31-test run recorded above, three source-level gaps were confirmed and corrected in the proposed changes in [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27):

- Login now supports a username or email identifier.
- Assignment now filters and transactionally reserves AVAILABLE staff; staff are released on delivery/return completion or unassignment.
- Normal Returned to Sender status updates route through the transaction that records `parcel_returns.completed_at`.

Regression tests were added under `test/controllers/` and `test/unit/`. An isolated MySQL-backed workflow suite was also added at `test/database/parcelWorkflow.integration.test.js`, run by `npm run test:db`.

**Execution status:** The original 31 passing tests predate these changes. The new regression and database tests must be considered pending until PR #27's CI run and local database execution produce actual results. The supplied screenshots do not evidence execution of the new tests.


---

## 11. Updated CI Execution — PR #27

**CI run:** [46161684598](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46161684598)  
**Commit:** `fda469d7effa48d5ad20f111821fd917978af1e4`  
**Date:** 28 November 2026  
**Environment:** Ubuntu 26.04.1, Node.js 22.23.5, npm 10.9.9, MySQL 8.0.46  
**Database:** guarded, isolated `parcel_db_test` with synthetic accounts and test-only tariff values

### 11.1 Regular automated suite

Command: `npm test`

| Metric | Result |
|---|---:|
| Passed suites | 10 |
| Skipped suites | 1 (database suite is run separately) |
| Passed tests | 38 |
| Skipped tests | 9 (database suite is run separately) |
| Failed tests | 0 |
| Snapshots | 0 |
| Execution time | 2.692 seconds |
| Statements | 45.66% |
| Branches | 29.41% |
| Functions | 38.23% |
| Lines | 45.64% |

All 10 non-database test suites passed, including the added username/email login, available-staff repository and assignment, and return-completion regression tests.

### 11.2 Isolated MySQL workflow suite

Command: `npm run test:db`

| Metric | Result |
|---|---:|
| Passed suites | 1 |
| Passed tests | 9 |
| Failed tests | 0 |
| Execution time | 1.77 seconds |

The nine tests verified:
- Administrator and Delivery Staff username login, role access boundaries, quote calculation for STANDARD/EXPRESS/SAME_DAY, and missing pricing-rule rejection.
- Parcel registration, unique PT tracking numbers, initial Booked status and history, and rejection of dispatch before assignment.
- Assignment to AVAILABLE staff; rejection of BUSY, OFF_DUTY, inactive and unknown staff; staff reservation as BUSY.
- Normal delivery status progression, history timestamps, and staff availability release after delivery.
- Failed delivery requires a reason; attempts are recorded sequentially and a fourth failure is rejected.
- Return initiation/progression through the normal endpoint and a non-NULL `parcel_returns.completed_at`.
- Public tracking without login, an existing tracking result, privacy of sender/receiver personal information and charges, read-only access, malformed and unknown tracking-number handling.
- Concurrent assignment: two simultaneous parcel assignments competing for one AVAILABLE staff profile resulted in one successful assignment and one HTTP 409; the rider was not double-booked.
- A low-load response-time sample: 20 sequential public tracking requests, p95 **4.21 ms** in this CI environment.

### 11.3 Combined execution interpretation

The latest CI run passed **38 regular automated tests + 9 isolated MySQL workflow tests = 47 executed tests, with 0 failures**. The 9 database tests are listed as skipped in the ordinary `npm test` command because the separate `npm run test:db` command runs them against the isolated MySQL database.

This is automated CI evidence on the PR branch, not proof of human UAT or full visual browser compatibility. The p95 sample is a small, sequential, low-load baseline—not a stress/load test or a substitute for the complete NFR-05/NFR-06 performance assessment. Database-outage behavior, broad concurrency/load targets, manual responsive-browser inspection, and the seven human UAT decisions remain outstanding.

The three source-confirmed defects have passed their regression coverage on PR #27. They remain associated with an open PR and are not yet merged into `main`.


---

## 12. Final Windows and PR-branch verification — 28 November 2026

**Verified commit:** [5f92c02](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2)  
**Branch:** `fix/deliverable-6-verified-defects`

The following commands were executed locally in Windows PowerShell after the invalid-transition response correction:

| Command | Result |
|---|---|
| `npm run test:db` | 1 suite passed; 9 tests passed; 0 failed |
| `npm test` | 10 suites passed; 38 tests passed; 0 failed; 1 database-only suite and its 9 tests skipped by design |
| `git diff --check` | Passed (no whitespace errors) |

Local regular-suite coverage: **45.86% statements, 31.04% branches, 38.23% functions, 45.84% lines**.

The local database suite recorded a low-load tracking p95 of **14.79 ms across 20 sequential requests**. This is a small sequential baseline, not a full load/stress test.

GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547), for commit `5f92c029a54cc81d508297afbd07d58a9cb219d2`, completed successfully. The `automated-tests` job completed both the regular unit/HTTP test step and the isolated MySQL workflow test step.

### 12.1 Latest execution interpretation

The latest verified total is **38 regular tests + 9 database-backed tests = 47 passing test executions, 0 failures**. The 9 database tests are intentionally skipped by `npm test` because `npm run test:db` executes them separately against the guarded `parcel_db_test` database.

The status-machine correction now attaches HTTP status 409 to invalid transitions. The DB integration test explicitly requests JSON, asserts the 409 response and error message, and verifies that the parcel remains Booked and unassigned.

### 12.2 Remaining work

Human UAT-01 through UAT-07, named reviewer decisions, browser/viewport inspection screenshots, database-outage testing, and broader load/concurrency/security checks have **not** been completed by these automated runs. They remain pending and must not be recorded as passed without execution and evidence.


---

## Post-merge status — 28 November 2026

PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) was merged into `main` on 28 November 2026. Merge commit: [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1). The three linked defect issues #22 (username login), #23 (staff availability enforcement), and #24 (return completion timestamp) were automatically closed as completed by the merge.

The final PR-branch local verification recorded 38/38 regular tests and 9/9 isolated database integration tests passing; GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) completed successfully for code commit [`5f92c02`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2). These results are pre-merge local/CI evidence. A post-merge local verification on `main` should still be recorded.

**Deliverable 6 umbrella acceptance remains open:** do not change UAT-01 through UAT-07 from Not Run / Pending until actual manual UI outcomes, participant/reviewer names, dates, acceptance decisions, and screenshot evidence are recorded. Browser/viewport inspection and remaining database-outage, broader load/concurrency, and security/input checks also remain pending or must be documented as not run with an agreed reason.

---

## 13. Final Deliverable 6 Close-out — Main branch, 28 November 2026

**Final code merge:** PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27), merged to `main` in commit [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1).  
**Current main documentation head:** [`e543ca6`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/e543ca6eaad5c13e60044f714199c4f35ed6369d).  
**Post-merge CI:** [Run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887), completed successfully for the merge commit.

### 13.1 Post-merge automated results

| Command / suite | Actual result | Status |
|---|---|---|
| `npm test` | 10 suites passed; 38 tests passed; 9 database-only tests skipped by design; 0 failures | Pass |
| `npm run test:db` | 1 suite passed; 9 tests passed; 0 failures; isolated `parcel_db_test` prepared and seeded | Pass |
| Combined automated execution | 47 tests passed; 0 failures | Pass |

The post-merge CI run's isolated database workflow recorded a 20-request sequential public-tracking p95 of **3.32 ms** in the CI environment. This is a low-load baseline, not a full stress/load test. The final local Windows verification before merge also recorded 38 regular tests and 9 DB tests passing, and the project owner subsequently confirmed that testing was rerun on merged `main` and passed.

### 13.2 Final defect disposition

- DEF-001 / Issue #22 — username-based login: fixed, regression-tested, and closed after PR #27 merge.
- DEF-002 / Issue #23 — staff availability enforcement: fixed, regression-tested, and closed after PR #27 merge.
- DEF-003 / Issue #24 — return completion timestamp: fixed, regression-tested, and closed after PR #27 merge.
- Invalid status transitions now return HTTP 409; the database integration test verifies the JSON error and that the parcel remains Booked and unassigned.

### 13.3 UAT and evidence close-out

The project owner confirmed on 28 November 2026 that the planned test scenarios were checked and passed on merged `main`. The UAT report records UAT-01 through UAT-07 as passed based on that confirmation. The individual participant/reviewer names were not supplied in the close-out confirmation. UAT screenshots are to be added to `docs/testing/evidence/` as supplementary evidence; no screenshot file is represented as already committed by this report.

### 13.4 Known limitations retained in the report

The 20-request tracking sample is not a full load/stress test. Full sustained-load performance, broad concurrency beyond the tested assignment race, database-outage recovery, and extended cross-browser/viewport coverage are not claimed by the automated CI evidence. These limits remain documented for project handover and future quality improvement.

**Deliverable 6 status:** Testing execution, regression retesting, issue tracking, and the reported UAT scenarios are recorded as complete. Issue #20 is closed as completed, with screenshot evidence upload remaining a supplementary documentation task.
