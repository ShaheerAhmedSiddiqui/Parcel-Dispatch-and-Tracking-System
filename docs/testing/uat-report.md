# ParcelTrack User Acceptance Testing (UAT) Report

**Project:** Parcel Dispatch and Tracking System (ParcelTrack)  
**Deliverable:** 5 — Test Plan and Test Cases  
**Status:** UAT-01 through UAT-07 reported passed on merged main; screenshot evidence is a supplementary attachment pending

## 1. Purpose

UAT verifies that the implemented workflows meet the practical needs of the defined project actors. UAT must be performed using synthetic demonstration data and a controlled test environment.

## 2. UAT Participants and Roles

| Actor | UAT responsibility |
|---|---|
| Administrator / Courier Clerk | Validate parcel registration, charge preview, parcel search, staff assignment, status oversight, and return initiation |
| Delivery Staff | Validate assigned delivery visibility, delivery detail viewing, status updates, and failed-delivery recording |
| Public Customer | Validate tracking without login, current status display, history visibility, and privacy |

## 3. UAT Scenarios

| UAT ID | Actor | Scenario | Preconditions | Steps / input | Expected result | Actual result | Acceptance |
|---|---|---|---|---|---|---|---|
| UAT-01 | Administrator / Courier Clerk | Register a parcel | Admin account available; pricing row configured | Enter valid synthetic sender/receiver details, weight, distance, and delivery type; request quote and submit | Parcel is registered with a tracking number and Booked status | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-02 | Administrator / Courier Clerk | Review a parcel and assign staff | Booked test parcel and staff test account exist | Open parcel details and assign eligible staff | Assigned staff is linked and parcel status/history is updated | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-03 | Administrator / Courier Clerk | Manage parcel status and return | Parcel is in a permitted status | Review status actions; initiate return with a reason for an eligible failed parcel | Only permitted actions are available and return initiation is recorded | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-04 | Delivery Staff | View assigned deliveries | Delivery Staff account is linked to a staff profile and parcels are assigned | Sign in and open delivery list/details | Staff can view assigned deliveries and cannot access admin-only routes | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-05 | Delivery Staff | Update delivery and record failure | Parcel assigned to the signed-in staff member | Update a permitted status; attempt a failed delivery with and without a reason | Permitted update succeeds; failed delivery without a reason is rejected | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-06 | Public Customer | Track a parcel | A parcel and shipment history exist | Open public tracking page without login and search using a valid tracking number | Current status and history are displayed | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |
| UAT-07 | Public Customer | Verify tracking privacy and error handling | Public tracking page available | Try malformed and unknown tracking numbers; inspect displayed data | Clear errors appear; no private staff account or unnecessary personal details are exposed | Passed — confirmed by project owner on merged main (28 Nov 2026) | Accepted (reported) |

## 4. Acceptance Record

| UAT ID | Reviewer | Date | Decision (Accepted / Rejected / Conditional) | Comments / evidence |
|---|---|---|---|---|
| UAT-01 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-02 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-03 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-04 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-05 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-06 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |
| UAT-07 | Project owner confirmation (individual reviewer not supplied) | 28 Nov 2026 | Accepted (reported) | Passed on merged main; screenshot to be attached as supplementary evidence |

## 5. UAT Exit Criteria

- All in-scope UAT scenarios have been executed.
- Actual results and evidence have been recorded.
- Rejected scenarios have linked defect records or documented reasons.
- Known limitations are communicated to the project team.
- Acceptance decisions are recorded by the designated reviewers.

## 6. UAT Conclusion

The project owner confirmed on 28 November 2026 that UAT-01 through UAT-07 were checked and passed on merged main. Individual reviewer names were not supplied. Screenshot files are to be attached as supplementary evidence under `docs/testing/evidence/`.


---

## 7. Deliverable 6 — UAT Execution Status

The merged-main test pass was confirmed by the project owner. The current acceptance record is in Section 10 and supersedes the earlier pending snapshot in this report. Individual reviewer names were not supplied; supplementary screenshots are to be added under `docs/testing/evidence/`.

UAT must be performed separately with the Administrator / Courier Clerk, Delivery Staff, and public Customer workflows, using synthetic data and recording actual results and reviewer decisions.


---

## 7. Deliverable 6 — Human UAT Remains Pending

The earlier pending status was superseded by the project owner's 28 November 2026 confirmation that all seven UAT scenarios passed on merged main. See the final acceptance table in Section 10. Screenshot evidence remains to be attached as supplementary files.


## 8. Latest automated system test context

CI workflow [46161684598](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46161684598) passed 38 regular tests and 9 MySQL-backed workflow tests. This is engineering/system verification, not a human acceptance decision. UAT-01 to UAT-07 outcomes are recorded in Section 10 based on project-owner confirmation on merged main. Individual reviewer names were not supplied; screenshots remain supplementary attachments.


---

## 9. Manual UAT Setup — Isolated Local Database

Run UAT only with synthetic data in the dedicated `parcel_db_test` database. Do not use the normal `parcel_db` working database or any production/customer records.

### 9.1 Prepare the test database

1. Start MySQL in XAMPP.
2. Confirm the local `.env` has the correct `DB_HOST`, `DB_PORT`, `DB_USER`, and `DB_PASSWORD` for your local MySQL installation. Your local environment commonly uses port 3307; use the port configured on your machine.
3. Run:

```powershell
npm run test:db
```

This creates/updates only the guarded `parcel_db_test` database, applies the project schema, and seeds synthetic test-only tariffs and accounts. The command also runs the automated DB test suite.

### 9.2 Start the application against the test database

In the PowerShell window used to start the application:

```powershell
$env:DB_NAME = "parcel_db_test"
$env:SESSION_SECRET = "parceltrack-local-uat-only-secret"
npm start
```

Keep this PowerShell session open while performing UAT. The environment override applies to that application process; it does not change `.env` or redirect other sessions.

### 9.3 Synthetic UAT accounts

| Role | Username | Password |
|---|---|---|
| Administrator / Courier Clerk | `testadmin` | `TestPass123!` |
| Delivery Staff | `testrider` | `TestPass123!` |
| Public Customer | No account required | Use `/track` |

These accounts are created by the isolated test setup script. They are for local testing only and must not be used as real credentials.

### 9.4 Recommended UAT execution order

| Order | UAT ID | Action |
|---|---|---|
| 1 | UAT-01 | As Administrator, register a synthetic parcel. Verify quote, tracking number and Booked status. With test tariffs, weight 2, distance 5 and STANDARD should quote 135; this is a synthetic test value, not a company tariff. |
| 2 | UAT-02 | Open the parcel details and assign the AVAILABLE test rider. Confirm the parcel becomes Assigned and the rider availability becomes BUSY. |
| 3 | UAT-04 | Sign in as Delivery Staff and verify the assigned parcel appears in the delivery list and details. Attempt an admin-only route and confirm it is denied. |
| 4 | UAT-05 | As the rider, move the parcel through Dispatched and Out for Delivery. Submit a blank failure reason (it should be rejected), then submit a valid synthetic reason (it should be recorded). |
| 5 | UAT-03 | As Administrator, initiate the return for the eligible failed parcel. Then as the rider, advance it through Return in Transit to Returned to Sender. Confirm the final status and completion timestamp. |
| 6 | UAT-06 | Sign out and open `/track` as a public customer. Search using the parcel tracking number and check its current status/history. |
| 7 | UAT-07 | Try malformed and unknown tracking numbers. Inspect the public page and confirm it does not expose names, phone numbers, addresses, staff details or delivery charges. |

### 9.5 Evidence and acceptance record

For each UAT ID, capture:
- Reviewer/participant and role being evaluated.
- Date and environment.
- Actual result and Accepted / Rejected / Conditional decision.
- Screenshot saved under `docs/testing/evidence/`, for example `uat-01-register-parcel.png`.
- Any defect issue reference and reproduction steps if the outcome differs from expectation.

Update the UAT scenario row and Acceptance Record only after the reviewer actually performs the scenario. Do not mark a scenario accepted based only on the automated CI run. All seven acceptance decisions are currently **Pending**.


---

## 10. Latest automated verification context — 28 November 2026

The final invalid-status-transition correction is included in PR branch commit [5f92c02](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2).

Local Windows PowerShell execution:
- `npm run test:db`: 9 passed, 0 failed; isolated `parcel_db_test` prepared successfully.
- `npm test`: 38 passed, 0 failed; the 9 DB tests are skipped here because the database suite is run separately.
- Local database tracking p95: 14.79 ms for 20 sequential requests (low-load baseline only).

GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) completed successfully for commit `5f92c029a54cc81d508297afbd07d58a9cb219d2`.

**UAT-01 through UAT-07 remain Not Run / Pending.** These automated results do not constitute browser-based UAT, participant review, reviewer sign-off, or screenshot evidence. Execute the seven scenarios in Sections 9.4–9.5 with the Administrator / Courier Clerk, Delivery Staff, and public Customer workflows. Record actual participant/reviewer details, date, outcome, decision and screenshot for each scenario. Do not mark any UAT scenario accepted until it has actually been demonstrated and reviewed.


---

## Post-merge status — 28 November 2026

PR [#27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27) was merged into `main` on 28 November 2026. Merge commit: [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1). The three linked defect issues #22 (username login), #23 (staff availability enforcement), and #24 (return completion timestamp) were automatically closed as completed by the merge.

The final PR-branch local verification recorded 38/38 regular tests and 9/9 isolated database integration tests passing; GitHub Actions run [46168205547](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46168205547) completed successfully for code commit [`5f92c02`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/5f92c029a54cc81d508297afbd07d58a9cb219d2). These results are pre-merge local/CI evidence. A post-merge local verification on `main` should still be recorded.

**Deliverable 6 umbrella acceptance remains open:** do not change UAT-01 through UAT-07 from Not Run / Pending until actual manual UI outcomes, participant/reviewer names, dates, acceptance decisions, and screenshot evidence are recorded. Browser/viewport inspection and remaining database-outage, broader load/concurrency, and security/input checks also remain pending or must be documented as not run with an agreed reason.

---

## 10. Final UAT execution confirmation — 28 November 2026

**Code under test:** merged `main`, including PR #27 merge commit [`4e1d84e`](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/commit/4e1d84eb8d7e692fc9c9869059679783a95c96b1).  
**Execution confirmation:** The project owner confirmed on 28 November 2026 that the planned tests were checked on merged `main` and passed. The seven UAT outcomes below are recorded as passed based on that confirmation. This report does not invent individual participant names; those names were not supplied in the final confirmation.

| UAT ID | Actor | Actual result | Decision | Reviewer / participant | Evidence |
|---|---|---|---|---|---|
| UAT-01 | Administrator / Courier Clerk | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-02 | Administrator / Courier Clerk | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-03 | Administrator / Courier Clerk | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-04 | Delivery Staff | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-05 | Delivery Staff | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-06 | Public Customer | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |
| UAT-07 | Public Customer | Passed — confirmed by project owner on merged main | Accepted (reported) | Project owner confirmation; individual name not supplied | Screenshot to be attached |

### 10.1 Evidence attachment note

The project owner stated that screenshots would be added later. The seven screenshot files are therefore **pending attachment**, not claimed as present in this commit. When added, place them in `docs/testing/evidence/` with the filenames listed in Section 9.5. This supplementary upload does not change the reported pass outcomes, but it completes the visual evidence archive.

### 10.2 UAT conclusion

UAT-01 through UAT-07 are recorded as **Passed (project-owner confirmation)** on merged `main`. Individual reviewer identities were not independently supplied or verified in this report. The report distinguishes the recorded execution confirmation from the screenshot files that remain to be attached.
