# ParcelTrack Software Quality Metrics Report

**Project:** Parcel Dispatch and Tracking System (ParcelTrack)  
**Deliverable:** 7 — Software Quality Metrics Report  
**Measurement baseline:** Merged `main`, code merge commit [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1)  
**Post-merge CI run:** [GitHub Actions run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887)  
**Report prepared:** 29 November 2026

---

## 1. Executive Summary

This report evaluates ParcelTrack using measured test execution, requirements traceability, defect retesting, response-time sampling, and code coverage from Deliverable 6.

| Metric | Result | Interpretation |
|---|---:|---|
| Automated test pass rate | **100% (47/47)** | All test executions in the post-merge CI workflow passed |
| Functional requirement execution coverage | **88.57% (31/35)** | 31 functional requirements have Pass or Partial Pass execution evidence; 4 remain Not Run |
| Fully passed functional requirements | **77.14% (27/35)** | 27 of 35 functional requirements are recorded as Pass; 4 are Partial and 4 Not Run |
| Retest pass rate | **100% (4/4)** | All four recorded defect/fix retest records are Pass |
| Public tracking p95 sample | **3.32 ms** | Below the 2,000 ms NFR reference in a 20-request sequential low-load sample; not a formal load-test result |
| Jest line coverage | **45.84%** | Overall line coverage is limited; controller and repository layers need more automated tests |

The metrics show strong results for the executed automated checks and recorded defect retests. They also reveal incomplete functional requirement execution, low overall code coverage, and insufficient workload evidence for a formal performance conclusion.

## 2. Measurement Scope and Evidence

The measurements use the post-merge CI run associated with the PR #27 merge commit on `main`.

**Primary evidence**
- Post-merge GitHub Actions run [46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887). Its job log records the regular Jest suite and the separate isolated MySQL workflow suite.
- `docs/testing/requirements-traceability-matrix.md` — functional requirement mappings and execution states.
- `docs/testing/retesting-report.md` — RET-001 through RET-004.
- `docs/testing/system-testing-report.md` — SYS-01 through SYS-09, including the tracking response-time sample.
- `docs/testing/test-execution-report.md` and `docs/testing/evidence/automated-test-run.md` — execution and coverage evidence.
- `docs/testing/defect-log.md` — three source-confirmed defects and their disposition.

**Measurement rules**
1. The regular `npm test` command runs the 38 non-database tests. It intentionally skips the database-only suite.
2. The separate `npm run test:db` command runs the 9 MySQL-backed workflow tests against the guarded `parcel_db_test` database.
3. Test pass rate combines the two non-overlapping executions. The 9 skipped entries in the regular Jest run are not counted as failures; they are run by the separate database command.
4. Requirements are counted from the 35 Functional Requirement rows (FR-01 through FR-35) in the main functional requirements table of the RTM. Each row is counted once.
5. A requirement with a Partial Pass status is counted as having execution evidence, but not as fully passed.
6. Retest pass rate uses only the four explicitly recorded retest records RET-001 through RET-004. It is not a claim that every possible defect in the product has been found or removed.

## 3. Metric 1 — Automated Test Pass Rate

### Definition

The percentage of test cases executed in the measured run that completed successfully.

### Formula

```text
Test Pass Rate = (Passed test executions / Total executed test executions) × 100
```

### Calculation

Post-merge CI run 46170026887 recorded:

- Regular unit and HTTP integration suite: 38 passed, 0 failed.
- Isolated MySQL workflow suite: 9 passed, 0 failed.

```text
Total passed = 38 + 9 = 47
Total executed = 47 + 0 failed = 47

Test Pass Rate = (47 / 47) × 100
               = 100%
```

### Result and interpretation

**Result: 100% (47 of 47 test executions passed).**

The CI workflow completed both test steps successfully on the merged code. The database suite covered role boundaries, quotation and parcel registration, tracking-number uniqueness, staff availability and assignment, delivery attempts, return completion, public tracking/privacy behavior, concurrent assignment protection, and a limited tracking response-time sample.

This result applies only to the tests actually executed by the workflow. It does not mean every test case in the full test catalogue was executed, nor does it prove absence of defects.

**Evidence:** [Post-merge CI run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887).

## 4. Metric 2 — Functional Requirements Test Coverage

### Definition

This metric measures how many in-scope functional requirements have traceable test-case mappings and how many have execution evidence recorded in the RTM.

Two related values are shown so that planned traceability is not confused with executed verification.

### Formula A — Requirements mapped to test cases

```text
Mapped Requirement Coverage =
  (Functional requirements mapped to test cases / Total functional requirements) × 100
```

### Calculation A

The functional section of the RTM contains 35 requirements (FR-01 through FR-35). All 35 rows contain at least one test-case mapping.

```text
Mapped Requirement Coverage = (35 / 35) × 100
                             = 100%
```

### Formula B — Requirements with execution evidence

```text
Execution-backed Requirement Coverage =
  (Requirements marked Pass or Partial Pass / Total functional requirements) × 100
```

### Calculation B

The RTM records:

| Functional requirement state | Count |
|---|---:|
| Pass | 27 |
| Partial Pass | 4 |
| Not Run | 4 |
| **Total functional requirements** | **35** |

```text
Requirements with execution evidence = 27 + 4 = 31

Execution-backed Requirement Coverage = (31 / 35) × 100
                                      = 88.57%
```

Fully passed functional requirement ratio:

```text
Fully Passed Requirement Ratio = (27 / 35) × 100
                                = 77.14%
```

### Result and interpretation

- **Mapped coverage: 100% (35/35).** Every functional requirement has at least one test-case identifier in the RTM.
- **Execution-backed coverage: 88.57% (31/35).** Thirty-one requirements have Pass or Partial Pass evidence.
- **Fully passed ratio: 77.14% (27/35).** Twenty-seven requirements are marked Pass.
- **Not Run: 4/35 (11.43%).** FR-02, FR-04, FR-10, and FR-13 remain Not Run in the main functional RTM table.
- **Partial Pass: 4/35 (11.43%).** FR-06, FR-07, FR-09, and FR-23 have some test evidence, but the RTM records remaining checks.

The important distinction is that 100% mapping does not mean 100% execution or acceptance. The four Not Run and four Partial Pass requirements identify where further test work would increase confidence.

**Evidence:** `docs/testing/requirements-traceability-matrix.md`, Functional Requirements section (FR-01 to FR-35).

## 5. Metric 3 — Defect Retest Pass Rate

### Definition

The percentage of documented defect/fix retest records that passed their stated verification.

This is a retest pass rate. It is not labelled as a general defect removal percentage because the project does not establish that every possible defect has been discovered.

### Formula

```text
Retest Pass Rate = (Passed retest records / Total executed retest records) × 100
```

### Calculation

The Deliverable 6 retesting report contains four retest records:

- RET-001 — username-based login.
- RET-002 — delivery staff availability enforcement.
- RET-003 — return completion timestamp.
- RET-004 — invalid status transition response (HTTP 409 and unchanged parcel state).

All four records are marked Pass; the associated fixes were merged into `main`.

```text
Retest Pass Rate = (4 / 4) × 100
                 = 100%
```

### Result and interpretation

**Result: 100% (4 of 4 recorded retests passed).**

The recorded corrections passed their targeted regression checks. The first three defects were linked to issues #22, #23 and #24, which were closed after PR #27 was merged. RET-004 verifies that an invalid transition returns HTTP 409 and that the parcel remains Booked and unassigned.

This metric covers only the four retest records in the report. It must not be interpreted as a 100% product-wide defect removal rate.

**Evidence:** `docs/testing/retesting-report.md`, RET-001 through RET-004; merged PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27).

## 6. Metric 4 — Public Tracking Response-Time Sample

### Definition

The 95th percentile (p95) response time from a small sequential sample of public tracking requests in the isolated CI database workflow.

### Recorded result

The post-merge CI run 46170026887 recorded:
- 20 sequential public tracking requests.
- p95 response time: **3.32 ms**.
- NFR-05 reference stated in the RTM: 95% of normal requests within **2 seconds (2,000 ms)**.

### Comparison

```text
Observed p95 as a percentage of the 2,000 ms reference =
  (3.32 / 2,000) × 100
= 0.166%
```

### Result and interpretation

The measured 3.32 ms p95 from this sample is numerically below the 2,000 ms reference. It is useful as a low-load baseline for the tested CI environment.

**It is not sufficient to mark the formal performance requirement as conclusively passed.** The sample contains only 20 sequential requests and does not represent sustained concurrent users, production network conditions, larger datasets, or peak load. The system testing report therefore continues to classify the broader performance assessment as partial.

**Evidence:** [Post-merge CI run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887), database workflow output; `docs/testing/system-testing-report.md`, SYS-09 and NFR-05/NFR-06.

## 7. Supporting Metric — Jest Code Coverage

The post-merge CI run reports the following Jest coverage:

| Coverage type | Measured coverage |
|---|---:|
| Statements | 45.86% |
| Branches | 29.41% |
| Functions | 38.23% |
| Lines | 45.84% |

### Interpretation

The overall line coverage is **45.84%**, so more than half of the instrumented lines were not exercised by the measured regular Jest suite. The post-merge CI table also shows substantially stronger coverage in the service and route layers than in controllers and repositories:

- Routes: 100% statements, branches, functions, and lines in the measured run.
- Services: 98.14% statements and 98.11% lines.
- Controllers: 27.16% statements and 27.32% lines.
- Repositories: 28.14% statements and 28.14% lines.

Coverage is not a direct measure of correctness. A covered line can still contain an incorrect assertion or untested boundary condition. However, the results identify controllers and repositories as priority areas for additional unit and integration tests.

**Evidence:** Jest coverage summary in the log for [post-merge CI run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887).

## 8. Metrics Not Calculated

### Defect density

Defect density is not calculated in this report. Although three source-confirmed defects were tracked and corrected, a meaningful, agreed software size measure (such as measured KLOC or function points for the same scope and version) is not recorded in the Deliverable 6 evidence. Dividing the defect count by an invented or incomplete size estimate would produce an unsupported metric.

### Defect removal effectiveness

A product-wide defect removal effectiveness percentage is not calculated. The four retest records support a **retest pass rate**, but the project does not have a complete, independently measured count of all defects introduced, discovered before release, and discovered after release. The 4/4 retest result must not be substituted for a broader defect removal effectiveness measure.

## 9. Quality Analysis

The measured evidence suggests:

1. **Executed automated checks are stable:** the post-merge CI workflow passed all 47 executed tests.
2. **Traceability is complete but execution is not:** all 35 functional requirements are mapped, but only 31 have some execution evidence and 27 are fully marked Pass.
3. **Recorded fixes were retested successfully:** all four documented retest records passed.
4. **Measured service response was quick under low load:** the 20-request sequential sample produced a 3.32 ms p95. More representative load testing is needed before making a production performance claim.
5. **Test depth is uneven:** route and service coverage is high, while controller and repository coverage is low. This creates risk around authorization, request validation, persistence, and transaction error paths.

## 10. Recommendations

| Priority | Recommendation | Reason from measured evidence |
|---|---|---|
| High | Add targeted tests for controller and repository branches, especially parcel, staff, tracking, and authorization paths | Controller coverage is 27.32% lines and repository coverage is 28.14% lines |
| High | Execute the remaining Not Run functional requirements: FR-02, FR-04, FR-10, FR-13 | Four functional requirements (11.43%) have no execution status beyond Not Run |
| High | Complete the remaining partial checks for FR-06, FR-07, FR-09, and FR-23 | These four requirements have evidence but are not fully passed in the RTM |
| Medium | Run a defined performance test with concurrent users, repeated runs, documented hardware/network, and a representative dataset | The current 20-request sequential sample is a low-load baseline only |
| Medium | Add database-outage/recovery and broader injection/input tests | NFR-10 and TC-046 remain unverified in the testing records |
| Medium | Perform and preserve browser/viewport compatibility evidence | TC-047 and relevant usability requirements need visual verification |
| Low | Record a consistent LOC or function-point size baseline if future defect-density reporting is required | A meaningful software-size denominator is not currently available |

## 11. Conclusion

The Deliverable 6 evidence supports a **100% automated test pass rate (47/47)**, **88.57% execution-backed functional requirement coverage (31/35)**, and a **100% retest pass rate (4/4)**. The measured low-load tracking p95 was 3.32 ms, and Jest line coverage was 45.84%.

These results show that the executed checks and recorded retests passed, while also identifying remaining functional test gaps and low controller/repository coverage. The response-time sample is not a substitute for a representative load test. Defect density and product-wide defect removal effectiveness are intentionally omitted because the required denominators are not available.

The recommended next quality improvements are to complete the remaining functional test cases, increase controller/repository coverage, and run representative performance, database recovery, and security-input tests.

---

## 12. Source Records

- `docs/testing/test-execution-report.md`
- `docs/testing/evidence/automated-test-run.md`
- `docs/testing/requirements-traceability-matrix.md`
- `docs/testing/retesting-report.md`
- `docs/testing/system-testing-report.md`
- `docs/testing/defect-log.md`
- [Post-merge GitHub Actions run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887)
- [PR #27 and merge history](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27)
