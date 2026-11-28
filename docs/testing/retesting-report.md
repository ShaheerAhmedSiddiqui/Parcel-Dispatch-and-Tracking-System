# ParcelTrack Retesting Report

**Project:** Parcel Dispatch and Tracking System (ParcelTrack)  
**Deliverable:** 6 — Test Execution and Defect Report  
**Status:** Three regression retests passed in PR #27 CI; main-branch merge and local environment verification are pending

## 1. Purpose

This report records verification performed after a defect correction. A passing initial test suite is not retesting; retesting requires a specific defect fix and a repeat execution of the failed scenario.

## 2. Retesting Summary

| Metric | Result |
|---|---:|
| Defect corrections in PR #27 | 3 |
| Defect-specific retests executed in CI | 3 |
| Retests passed | 3 |
| Retests failed | 0 |
| Pending merge/local parity verification | 3 fixes are not yet merged to `main` |

## 3. Retest Records

| Retest ID | Related defect | Fix commit / PR | Retest steps | Expected result | Actual result | Status |
|---|---|---|---|---|---|---|
| RET-001 | DEF-001 — Username login | [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) | Run authController regression tests and DB workflow with username/email | Both identifiers authenticate; role redirects work | Unit and DB workflow passed in CI run 46161684598 | Pass — PR branch; awaiting merge |
| RET-002 | DEF-002 — Staff availability enforcement | [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) | Run repository regression tests and DB assignment workflow with AVAILABLE, BUSY, OFF_DUTY, inactive and concurrent assignments | Only AVAILABLE staff can be assigned; staff reservation is transactional | Regression tests and MySQL scenarios passed, including concurrent single-rider reservation | Pass — PR branch; awaiting merge |
| RET-003 | DEF-003 — Return completion timestamp | [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) | Run repository regression test and DB return workflow; inspect `parcel_returns.completed_at` | Timestamp is persisted in the normal Returned to Sender flow | Unit regression and database return workflow passed; `completed_at` was non-NULL | Pass — PR branch; awaiting merge |

The three rows record fixes to the gaps confirmed by source inspection. Retesting proves the proposed PR-branch behavior under CI; it does not mean the fixes are already merged to `main`.

## 4. Regression Testing

The original Windows `npm test` run passed 31 tests before the fixes. It is a historical baseline. The later PR #27 CI run passed 38 regular tests and 9 isolated MySQL workflow tests. The three defect-specific regression records above are now Pass on the PR branch; repeat them after merge or against the final main commit before closing the defects.

## 5. Conclusion

All three fixes passed targeted regression coverage on PR #27. Keep the defect issues open until PR #27 is merged and the merged code is confirmed. Local Windows/XAMPP parity testing is still recommended before final project handover.


## 7. Current Retest Execution Link

The proposed regression tests and isolated database workflow suite are in [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27). CI run [46161684598](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46161684598) completed successfully: 38 regular tests and 9 MySQL workflow tests passed. The retest records above are Pass on the PR branch, pending merge to `main`.


---

## 8. Additional Retest — Invalid status transition response

| Retest ID | Related change | Fix commit / PR | Retest steps | Expected result | Actual result | Status |
|---|---|---|---|---|---|---|
| RET-004 | Invalid parcel status transition response contract | [commit 5f92c02](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2), PR #27 | Attempt to dispatch a Booked, unassigned parcel; request JSON; inspect status/message and persisted parcel | HTTP 409 with an invalid-transition message; parcel remains Booked and unassigned | Local `npm run test:db` passed 9/9 with explicit assertions; GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) passed | Pass — PR branch; awaiting merge |

## 9. Latest regression verification — 28 November 2026

- Local `npm test`: 38 passed, 0 failed (9 database tests skipped here by design).
- Local `npm run test:db`: 9 passed, 0 failed.
- GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547): completed successfully for commit `5f92c029a54cc81d508297afbd07d58a9cb219d2`.
- All these passes apply to the PR branch; merge to `main` and post-merge verification remain separate steps.


---

## Post-merge status — 28 November 2026

PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) was merged into `main` on 28 November 2026. Merge commit: [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1). The three linked defect issues #22 (username login), #23 (staff availability enforcement), and #24 (return completion timestamp) were automatically closed as completed by the merge.

The final PR-branch local verification recorded 38/38 regular tests and 9/9 isolated database integration tests passing; GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) completed successfully for code commit [`5f92c02`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2). These results are pre-merge local/CI evidence. A post-merge local verification on `main` should still be recorded.

**Deliverable 6 umbrella acceptance remains open:** do not change UAT-01 through UAT-07 from Not Run / Pending until actual manual UI outcomes, participant/reviewer names, dates, acceptance decisions, and screenshot evidence are recorded. Browser/viewport inspection and remaining database-outage, broader load/concurrency, and security/input checks also remain pending or must be documented as not run with an agreed reason.

---

## 10. Final post-merge regression disposition — 28 November 2026

PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) was merged to `main` in commit [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1). The linked defect issues #22, #23 and #24 were closed as completed on merge.

Post-merge GitHub Actions run [46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887) completed successfully:
- Regular suite: 38 passed, 0 failed.
- Isolated MySQL workflow: 9 passed, 0 failed.
- Combined: 47 passed, 0 failed.

The project owner also confirmed that the test set was checked and passed again on merged `main`. RET-001 through RET-004 are therefore retained as passed; their associated fixes are now in `main`, not merely on a proposed branch.

## 11. Deliverable 6 closure

The reported UAT-01 through UAT-07 outcomes are recorded as Passed in `uat-report.md`, based on project-owner confirmation dated 28 November 2026. Individual reviewer names were not supplied. Screenshot attachments remain a supplementary evidence-upload task. Full stress/load and database-outage testing are not claimed by the small automated performance sample and remain documented limitations.
