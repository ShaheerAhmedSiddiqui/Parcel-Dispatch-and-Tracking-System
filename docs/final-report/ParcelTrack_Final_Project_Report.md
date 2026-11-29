# ParcelTrack — Final Project Report

**Project:** Parcel Dispatch and Tracking System (ParcelTrack)  
**Course:** Software Quality Engineering — BS-V Software Engineering  
**Institution:** Sukkur IBA University  
**Deliverable:** 8 — Final Software Product and Report  
**Report date:** 29 November 2026  
**Repository:** [ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System)  
**Prepared by:** Shaheer Ahmed Siddiqui, Lakesh Kumar and Safeer Ahmed Mirani

---

## Document control

| Field | Value |
|---|---|
| Document | Final Project Report |
| Project | Parcel Dispatch and Tracking System (ParcelTrack) |
| Course | Software Quality Engineering |
| Institution | Sukkur IBA University |
| Version | 1.0 — Deliverable 8 final project report |
| Date | 29 November 2026 |
| Code baseline | GitHub `main` baseline verified at commit `37c458dcff676aeb0a3986eb8827806bbe6063c9` (`37c458d`) on 29 November 2026 |
| Primary sources | Course project proposal, updated SRS, updated SDS, repository, D6 testing evidence and D7 metrics report |

> **Release-status note:** This is the consolidated Deliverable 8 final report. The project team confirmed final code verification, clean local setup, application workflow demonstrations, UAT screenshot evidence, contribution verification, documentation review, privacy checks, team acceptance and merging of the final DLV-8 pull request into `main`.

## 1. Executive summary

ParcelTrack is a browser-based parcel dispatch and tracking application for a small courier operation. It centralizes parcel registration, configurable delivery-charge calculation, tracking-number generation, delivery-staff assignment, shipment status management, failed-delivery recording, return handling and public parcel tracking.

The system is implemented with Node.js and Express.js, EJS-rendered pages, browser-side HTML/CSS/JavaScript and MySQL. Its actors are the Administrator/Courier Clerk, Delivery Staff (also called Rider in the interface) and Public Customer. Customers do not need an account and can only view reduced tracking information through the public tracking page.

The project applies Software Quality Engineering practices across requirements, design, version control, issue tracking, test planning, execution, defect correction, regression testing and quality measurement. The D6/D7 evidence records 47 automated test executions passed out of 47 (38 regular Jest/Supertest tests and 9 separate MySQL-backed workflow tests), a 100% recorded retest pass rate for four listed retests, and 88.57% execution-backed functional-requirement coverage. These results apply to the documented test evidence; they do not establish that every requirement, browser combination or production workload has been tested.

The project is an academic demonstration and local development application. It is not described as production-ready. Remaining limitations include incomplete controller/repository code coverage, incomplete execution of some functional requirements, a low-load-only response-time sample, no formal sustained load test, no documented database-outage recovery exercise, limited browser and viewport verification evidence, and security hardening items such as CSRF protection and login rate limiting.

## 2. Introduction

### 2.1 Problem statement

Courier operations need reliable handling of parcel registration, charges, staff assignment, shipment progress and failed deliveries. When these activities are handled manually or through disconnected records, errors can include duplicate tracking numbers, incorrect delivery charges, invalid status changes and incomplete delivery records.

ParcelTrack addresses this problem by maintaining parcel information and shipment history in one application. Authorized staff manage parcels and delivery workflows. A customer can use a tracking number to view the current status and available shipment history without accessing staff functions or private operational data.

### 2.2 Project objectives

The project proposal identifies these objectives:

1. Develop a web-based system for parcel registration and dispatch operations.
2. Calculate delivery charges from weight, distance and delivery-type pricing rules.
3. Generate unique tracking numbers and maintain shipment history.
4. Manage delivery-staff assignments and enforce valid shipment status transitions.
5. Record failed delivery attempts and manage return-to-sender operations.
6. Identify functional and non-functional requirements with acceptance criteria.
7. Plan and execute unit, integration, system and user-acceptance testing where applicable.
8. Track, classify, correct and retest software defects.
9. Evaluate quality using measurable metrics such as test pass rate, requirements coverage and defect retest success.
10. Use GitHub for source control, collaboration, issue tracking and project documentation.

### 2.3 Project scope

**Implemented/in-scope workflow areas**

- Staff authentication and role-based access.
- Parcel registration and validation.
- Tracking-number generation in the PT-###### format.
- Configurable delivery-charge quotation and server-side recalculation.
- Administrator parcel listing, search and detail management.
- Delivery-staff assignment and availability enforcement.
- Shipment status updates and timestamped history.
- Failed-delivery attempts with a required reason and a maximum of three attempts.
- Administrator-initiated return workflow and return completion.
- Public, read-only parcel tracking with reduced information.

**Out of scope for this version**

- Live GPS tracking and interactive maps.
- Online payment integration.
- Real-time SMS or email notifications.
- External courier/shipping API integration.
- Advanced route optimization or automated delivery scheduling.
- Customer account registration.

These excluded items are future possibilities from the project proposal/SRS and are not part of the delivered scope.

## 3. Users and functional overview

### 3.1 System actors

| Actor | Access | Main responsibilities |
|---|---|---|
| Administrator / Courier Clerk | Authenticated ADMIN role | Register and search parcels, review charges, assign delivery staff, manage parcel status and initiate returns |
| Delivery Staff (Rider) | Authenticated DELIVERY_STAFF role | View assigned parcels, update permitted delivery statuses and record failed attempts |
| Public Customer | No account; public read-only access | Search by tracking number and view current status and available shipment history |

The database stores the two staff roles ADMIN and DELIVERY_STAFF. A customer is an unauthenticated visitor and does not have a customer login or dashboard. “Rider” is a user-interface synonym for Delivery Staff, not a separate role.

### 3.2 Core workflows

**Administrator / Courier Clerk**
1. Sign in using a username or email address and password.
2. View the administrator dashboard and parcel listing.
3. Enter parcel information and request a delivery-charge quote.
4. Register the parcel; the server recalculates the charge and saves the parcel and initial Booked history entry transactionally.
5. Review parcel details and assign an eligible available delivery-staff member.
6. Review progress and initiate a return for an eligible failed parcel.

**Delivery Staff**
1. Sign in to the staff area.
2. View the deliveries assigned to the signed-in staff profile.
3. Open an assigned delivery and review its shipment history.
4. Submit only permitted status transitions.
5. Record a failed-delivery attempt with a non-empty reason when applicable.
6. Complete the permitted return-in-transit workflow for an assigned parcel.

**Public Customer**
1. Open the public tracking page at /track.
2. Enter a tracking number such as PT-000001.
3. View the current status and available timestamped shipment history.
4. Receive an appropriate message for malformed or unknown tracking numbers.

The public tracking view is read-only and does not expose staff login details, staff account information, staff phone numbers, sender/receiver contact details, full addresses or delivery-charge data.

## 4. Requirements summary

The updated Software Requirements Specification (SRS) defines 35 functional requirements (FR-01 through FR-35) and 24 non-functional requirements (NFR-01 through NFR-24), together with use cases and business rules.

### 4.1 Functional requirement groups

| Requirement IDs | Area | Summary |
|---|---|---|
| FR-01–FR-04 | Authentication | Staff login, rejection of invalid/inactive credentials, role restrictions and logout |
| FR-05–FR-10 | Parcel registration and search | Register parcels, capture sender/receiver and parcel details, generate tracking numbers, validate input and search parcels |
| FR-11–FR-14 | Pricing | Use the selected pricing rule, calculate and round delivery charges, preview quotes and reject invalid values |
| FR-15–FR-18 | Staff assignment | Assign booked parcels to active delivery staff, retain the assignment and prevent dispatch before assignment |
| FR-19–FR-23 | Status and history | Restrict status updates, support defined statuses, record timestamps/history and reject invalid transitions |
| FR-24–FR-28 | Failed delivery and returns | Record failed attempts/reasons, enforce the three-attempt limit, initiate returns and complete the return workflow |
| FR-29–FR-35 | Public tracking | Provide public tracking, show status/history, handle invalid/unknown numbers and limit exposed information |

### 4.2 Non-functional requirement groups

| Requirement IDs | Quality area | Summary |
|---|---|---|
| NFR-01–NFR-04 | Usability | Understandable interface, clear validation messages and tracking without customer login |
| NFR-05–NFR-07 | Performance | Agreed response-time target and concurrent staff-use expectations |
| NFR-08–NFR-11 | Reliability | Accurate records, preserved history, service-error handling and unique tracking numbers |
| NFR-12–NFR-16 | Security | Authentication, role restrictions, password hashing, input validation and read-only public tracking |
| NFR-17–NFR-19 | Maintainability | Organized code, separation of responsibilities and configurable pricing |
| NFR-20–NFR-21 | Compatibility | Modern browser and desktop/laptop usability |
| NFR-22–NFR-24 | Data integrity | Unique tracking, pre-save validation and correct linkage between parcel and status updates |

The full requirement wording and acceptance criteria remain in the updated SRS and the requirements traceability matrix. This report summarizes the requirements; it does not replace the detailed SRS or RTM.

### 4.3 Requirement-to-implementation notes

The updated SRS/SDS were prepared before the final D6 fixes. The final merged code therefore contains improvements that should be read alongside those earlier design notes:

- **Login:** SRS FR-01 specifies email/password. The final login implementation accepts either username or email as the identifier, while retaining password validation and role-based routing.
- **Staff availability:** the final assignment workflow enforces availability, allowing assignment only to eligible AVAILABLE staff and protecting assignment with transactional checks.
- **Return completion:** the final return workflow records the completion timestamp when the parcel reaches Returned to Sender; this corrected the earlier gap where completed_at could remain NULL.
- **Invalid status transitions:** the corrected status-update contract returns HTTP 409 for an invalid transition and does not apply the invalid change.

The final source code and its test evidence take precedence over older descriptive notes in SRS/SDS sections that were written before these corrections. The original requirement wording is retained for traceability.

## 5. System design and architecture

### 5.1 Architectural approach

The design uses a three-tier client-server structure with an MVC-oriented Express application and separated backend modules.

| Tier / module | Technologies and responsibilities |
|---|---|
| Presentation tier | EJS-rendered HTML, CSS and browser JavaScript; displays public, administrator and delivery-staff pages |
| Application tier | Node.js and Express.js; mounts routes, manages sessions and role middleware, coordinates controllers, services and repositories |
| Data tier | MySQL accessed through mysql2/promise; stores accounts, staff profiles, parcels, pricing rules, history, delivery attempts and returns |

The backend request/data flow is:

**Routes → Middleware → Controllers → Services → Repositories → MySQL**

This describes the actual module flow; it does not imply separate microservices. EJS views and static assets are served by the same Express application.

### 5.2 Main components

- **Routes:** define browser-facing endpoints and attach access-control middleware.
- **Middleware:** checks authentication and role authorization.
- **Controllers:** handle HTTP requests, coordinate validation/business operations and render views or responses.
- **Services:** implement reusable rules such as charge calculation, tracking-number formatting, status transition checks and input validation.
- **Repositories:** contain parameterized SQL and transactional database operations.
- **Views:** EJS templates for home, login, admin, delivery-staff, parcel and tracking screens.
- **Database/configuration:** connection pool configuration, schema and seed scripts.

### 5.3 Database design

The schema defines seven principal tables:

| Table | Purpose |
|---|---|
| users | Staff account identity, username, email, password hash, role and active state |
| delivery_staff | Delivery-staff profile and availability linked to a user |
| pricing_rules | Unique delivery-type pricing configuration |
| parcels | Parcel details, tracking number, delivery charge, current status and assigned staff |
| shipment_history | Timestamped parcel status changes and remarks |
| delivery_attempts | Failed-delivery attempt number, staff, time and mandatory reason |
| parcel_returns | Return reason, initiating user and initiation/completion timestamps |

**Principal relationships**

- A delivery-staff profile is linked one-to-one with a user.
- One delivery-staff profile can be assigned many parcels over time.
- One parcel can have many shipment-history entries.
- One parcel can have many delivery-attempt records.
- A parcel can have at most one return record.
- Pricing is selected by delivery type; the schema does not define a foreign key from parcel delivery type to pricing_rules.

The schema uses primary keys, foreign keys, unique constraints, indexes, checks and transactions to protect important records and relationships. Parcel registration creates the parcel, assigns the tracking number derived from the new parcel ID and records the initial Booked history entry in a transaction. Status updates and associated history changes are also committed transactionally.

### 5.4 Pricing and tracking rules

The delivery-charge formula is:

**Charge = Base Charge + (Weight × Per-kg Rate) + (Distance × Per-km Rate)**

The amount is rounded to two decimal places. The pricing row is selected by delivery type (STANDARD, EXPRESS or SAME_DAY). The standard development seed does not insert approved pricing values. The separate database/demo-seed.sql file added during D8 provides synthetic example values for a local demonstration only; those sample rates must not be represented as official courier tariffs.

Tracking numbers use the PT- prefix followed by the six-digit, zero-padded parcel ID. A unique database constraint prevents duplicate tracking numbers.

### 5.5 Parcel status lifecycle

The implemented transition map defines the permitted lifecycle:

| Current status | Permitted next status |
|---|---|
| Booked | Assigned |
| Assigned | Dispatched; Booked (unassign) |
| Dispatched | Out for Delivery |
| Out for Delivery | Delivered; Delivery Failed |
| Delivery Failed | Out for Delivery (retry); Return Initiated |
| Return Initiated | Return in Transit |
| Return in Transit | Returned to Sender |
| Delivered | No further transition |
| Returned to Sender | No further transition |

A parcel cannot be dispatched directly from Booked. Delivery staff can update only parcels assigned to their staff profile. Failed attempts require a reason and are limited to three.

## 6. Implementation and technology

### 6.1 Technology stack

| Area | Technology |
|---|---|
| Runtime | Node.js |
| Backend framework | Express.js |
| Server-rendered templates | EJS |
| Browser UI | HTML, CSS and JavaScript |
| Database | MySQL |
| Database access | mysql2/promise |
| Authentication/session | express-session, bcryptjs |
| Environment variables | dotenv |
| Automated testing | Jest |
| HTTP testing | Supertest |
| Version control and collaboration | Git and GitHub |

### 6.2 Implemented application areas

The current application contains public home/about and tracking pages, staff login, an administrator dashboard, parcel listing/search, parcel registration and quotation, parcel details/assignment, delivery-staff worklist and delivery details/status updates. Return initiation/completion and public status history are included in the implemented workflow.

### 6.3 Security and privacy controls

Implemented controls include:

- Staff authentication and role-based route protection.
- Password verification against stored password hashes using bcryptjs.
- Session ID regeneration after successful login.
- Session cookie settings including httpOnly, SameSite=Lax, a two-hour maximum age and secure in production mode.
- Staff ownership checks for assigned-parcel actions.
- Server-side input validation, parameterized SQL and database constraints.
- Public tracking that returns a reduced set of tracking/status/history fields and has no public mutation route.

The default Express in-memory session store is suitable only for local demonstration. CSRF protection and login rate limiting/account lockout are not currently implemented. Database errors are not consistently mapped to a dedicated HTTP 503 response. These are limitations, not completed security features.

## 7. Installation and operation

The repository README is the operational setup guide and should be treated as the current source for commands and configuration. The following is the high-level setup sequence.

### 7.1 Prerequisites

- Node.js and npm (use a currently supported Node.js LTS release).
- MySQL Server or a local MySQL distribution such as XAMPP.
- Git.
- A terminal or MySQL client (or MySQL Workbench).

### 7.2 Local setup

1. Clone the repository and enter the project directory.
2. Install dependencies using npm install.
3. Create a local .env file by copying .env.example, then set the MySQL host, port, username, password, database name and a private session secret.
4. Run database/schema.sql against the MySQL server to create the parcel_db database and tables.
5. Run database/seed.sql on a fresh database to create local development accounts and staff profiles.
6. Run database/demo-seed.sql only when synthetic demonstration tariffs are needed. These are sample values, not approved business rates.
7. Start the server using npm start.
8. Open http://localhost:3000 (or the configured PORT).

The example configuration uses localhost:3307, user root, empty password and database parcel_db; adjust these values to match the local MySQL installation. The database scripts should be run in the order above on a fresh local database. The ordinary seed is not intended to be repeatedly executed against an already populated database.

### 7.3 Development login accounts

The development database/seed.sql creates the following local accounts:

| Role | Username | Email | Sample password |
|---|---|---|---|
| Administrator | admin | admin@parcel.test | Password@123 |
| Delivery Staff | ali | ali@parcel.test | Password@123 |
| Delivery Staff | sara | sara@parcel.test | Password@123 |

These are public development credentials for a local academic database only. They must not be used for real accounts or deployed environments. An inactive old staff account is also included in the seed and cannot sign in.

### 7.4 Test commands

    npm test
    npm run test:db

- npm test runs the regular Jest suite with coverage.
- npm run test:db prepares the guarded isolated parcel_db_test database with test-only accounts and synthetic prices, then runs the MySQL-backed workflow suite. Do not redirect this runner to the normal working or production database.

See the repository README and docs/testing/ for full setup details, test plans, scenarios, execution records and supporting evidence.

## 8. Software Quality Engineering activities

The project applied an issue- and pull-request-based workflow throughout its deliverables. This section summarizes the quality activities and then presents the detailed testing and verification evidence in Section 8.2.

| Activity | Evidence / outcome |
|---|---|
| Requirements specification | Updated SRS with functional/non-functional requirements, actors, use cases, business rules and acceptance criteria |
| Design specification | Updated SDS covering architecture, modules, database, route/workflow design, security and traceability |
| Architecture/database design | docs/design/ includes architecture and database design notes |
| Test planning | Test plan, scenarios/cases, equivalence partitioning and boundary-value analysis material in docs/testing/ |
| Requirements traceability | RTM maps FR/NFR and business rules to test case identifiers and records execution status |
| Test execution | Execution reports and automated test evidence |
| Defect management | Defect log, GitHub defect issues and correction pull requests |
| Retesting/regression | Retesting report records four targeted retest records |
| Quality measurement | Deliverable 7 software quality metrics report |
| Version control | Feature branches, commits, pull requests, issue links and GitHub Actions |

### 8.1 Defect correction and retesting

The D6 correction work was merged through [PR #27](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27). The associated defect issues #22, #23 and #24 were closed after the fixes were merged. The four recorded retests are:

| Retest | Area | Result recorded |
|---|---|---|
| RET-001 | Username/email login regression | Pass |
| RET-002 | Staff availability enforcement and assignment concurrency | Pass |
| RET-003 | Return completion timestamp persistence | Pass |
| RET-004 | Invalid status transition response and unchanged parcel state | Pass |

The retesting report records 4/4 passing retests. This is not a claim that all possible defects have been discovered or that the product has a 100% defect-removal effectiveness rate.

### 8.2 Testing and verification results

#### 8.2.1 Automated test execution

The post-merge CI evidence used by D7 records:

| Test group | Passed | Failed | Result |
|---|---:|---:|---|
| Regular Jest/Supertest suite | 38 | 0 | Pass |
| MySQL-backed workflow suite | 9 | 0 | Pass |
| **Combined executions** | **47** | **0** | **47/47 passed (100%)** |

The two suites run separately. The database-backed tests are intentionally skipped by the regular npm test command and run by npm run test:db against the guarded parcel_db_test database.

**D6/D7 baseline evidence:** [GitHub Actions post-merge run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887).

**Deliverable 8 branch verification:** [GitHub Actions PR run 46188806139](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46188806139) also completed successfully on the D8 branch. Its regular Jest/Supertest step recorded 38 passed, 0 failed (9 database tests intentionally skipped in that command); the separate MySQL workflow step recorded 9 passed, 0 failed. Combined: 47 passed, 0 failed. This confirms the automated workflow on the D8 branch; it does not replace a clean local setup, manual browser demonstration or screenshot evidence.

A successful automated run means the recorded tests passed. It does not prove that all application behaviors, every SRS requirement, all browser configurations or production load conditions are fully verified.

#### 8.2.2 Functional requirement execution status

The D7 report counts the 35 primary functional requirement rows in the RTM:

| RTM execution state | Requirements | Count |
|---|---|---:|
| Pass | 27 | 27 |
| Partial Pass | 4 | 4 |
| Not Run | 4 | 4 |
| **Total** | **FR-01 through FR-35** | **35** |

The four Not Run requirements are FR-02, FR-04, FR-10 and FR-13. The four Partial Pass requirements are FR-06, FR-07, FR-09 and FR-23. See the RTM for the exact test identifiers, status notes and remaining checks.

#### 8.2.3 User acceptance testing

The UAT report records UAT-01 through UAT-07 as passed based on project-owner confirmation on 28 November 2026 against merged `main`. Individual reviewer names were not supplied in the UAT report, so these outcomes are described as **project-owner-reported** rather than independently reviewer-signed. Supporting screenshots for all seven scenarios have since been captured and committed under `docs/screenshots/`; their filenames are listed in Section 8.2.4.

#### 8.2.4 UAT screenshot evidence

Genuine application screenshots for the seven recorded UAT scenarios are committed under `docs/screenshots/`:

| UAT scenario | Screenshot evidence |
|---|---|
| UAT-01 — Register parcel | `uat-01-register-parcel.png` |
| UAT-02 — Assign rider | `uat-02-assign-rider.png` |
| UAT-03 — Return workflow | `uat-03-return-initiated.png`, `uat-03-return-completion.png` |
| UAT-04 — Role access | `uat-04-rider-dashboard.png`, `uat-04-admin-access-denied.png` |
| UAT-05 — Delivery attempt | `uat-05-delivery-attempt.png`, `uat-05-failed-delivery.png` |
| UAT-06 — Public tracking | `uat-06-public-tracking.png` |
| UAT-07 — Invalid tracking and privacy | `uat-07-tracking-not-found.png`, `uat-07-tracking-privacy-errors.png` |

The screenshots are evidence of the displayed application states. The UAT pass outcomes remain project-owner-reported because individual reviewer sign-off names were not supplied in the UAT report.

#### 8.2.5 Other testing evidence

The `docs/testing/` directory contains the test plan, scenarios/cases, requirements traceability matrix, test execution report, system testing report, defect log, retesting report, UAT report and software quality metrics report. The `docs/screenshots/README.md` file is the evidence inventory and capture guide. Automated test output, GitHub Actions logs and database-test evidence remain separate test/CI evidence rather than application screenshots.

#### 8.2.6 Testing evidence index

The `docs/testing/` directory contains the test plan, scenarios/cases, requirements traceability matrix, test execution report, system testing report, defect log, retesting report, UAT report and software quality metrics report. The `docs/screenshots/README.md` file serves as the evidence inventory and capture guide; genuine screenshots of the running application for UAT-01 through UAT-07 are stored in `docs/screenshots/`. Automated test output, GitHub Actions logs and database-test evidence remain separate test/CI evidence and are not described as application screenshots.

## 9. Software quality metrics

The following values are taken from the Deliverable 7 Software Quality Metrics Report and its cited Deliverable 6 evidence.

| Metric | Result | Interpretation |
|---|---:|---|
| Automated test pass rate | 47/47 = **100%** | All test executions in the cited post-merge CI workflow passed |
| Functional requirement mapping coverage | 35/35 = **100%** | Every primary functional requirement has at least one test-case mapping |
| Execution-backed functional requirement coverage | 31/35 = **88.57%** | 27 Pass plus 4 Partial Pass; 4 remain Not Run |
| Fully passed functional requirement ratio | 27/35 = **77.14%** | Only requirements recorded as Pass count as fully passed |
| Recorded defect retest pass rate | 4/4 = **100%** | All four explicitly recorded retests passed |
| Public tracking p95 sample | **3.32 ms** | 20 sequential CI requests; low-load sample only, not formal load testing |
| Jest statement coverage | **45.86%** | Instrumented statements exercised in the measured regular suite |
| Jest branch coverage | **29.41%** | Branch coverage remains limited |
| Jest function coverage | **38.23%** | Function coverage remains limited |
| Jest line coverage | **45.84%** | More than half of instrumented lines were not exercised |

### 9.1 Interpretation

The recorded automated checks and retests passed. Requirements mapping is complete, but execution evidence and full pass status are not. Controller and repository coverage are comparatively low and are priorities for future test work.

The 3.32 ms p95 value came from 20 sequential public tracking requests in the CI test environment. It is a baseline measurement only. It does not establish that the NFR target of 95% of normal requests within two seconds has been met under an agreed representative workload or concurrent users.

### 9.2 Metrics deliberately not calculated

- **Defect density:** not calculated because the project evidence does not provide a meaningful, agreed software-size denominator for the same code scope/version (for example, measured KLOC or function points).
- **Product-wide defect removal effectiveness:** not calculated because the project does not have a complete count of all defects introduced, discovered before release and discovered after release. The 4/4 retest figure is a retest pass rate only.

## 10. Known limitations and constraints

The final report must communicate limitations rather than imply production readiness.

1. **Incomplete functional execution:** four functional requirements remain Not Run and four remain Partial Pass in the D7 RTM baseline.
2. **Incomplete code coverage:** overall Jest line coverage is 45.84%; controller and repository layers require more test depth.
3. **Performance evidence is limited:** the available 3.32 ms p95 sample contains only 20 sequential requests, not a sustained/concurrent load test.
4. **Database recovery testing:** a full database-outage and recovery scenario has not been evidenced as completed.
5. **Browser/responsive verification:** broader browser and viewport evidence has not been fully archived.
6. **Screenshot evidence:** genuine application screenshots covering UAT-01 through UAT-07 are committed under `docs/screenshots/`; the evidence inventory is maintained in `docs/screenshots/README.md`.
7. **Session storage:** the app uses Express's default in-memory session store, suitable only for local demonstration.
8. **Security hardening:** CSRF protection and login rate limiting/account lockout are not implemented.
9. **Pricing policy:** the standard seed does not define official rates. The D8 demo seed uses explicitly synthetic figures for demonstration only.
10. **Operational scope:** the current application does not include the excluded features listed in Section 2.3.

## 11. Individual contributions

The project proposal records these primary assigned responsibilities:

| Group member | Primary assigned responsibility | Assigned work described in proposal |
|---|---|---|
| Shaheer Ahmed Siddiqui | Development | Backend functionality, application routes, business logic, database integration and frontend integration |
| Lakesh Kumar | Testing and Evaluation (QA) | Test planning/cases, unit and integration testing, defect records, regression testing and quality metrics |
| Safeer Ahmed Mirani | Documentation | Proposal, SRS, design documentation, test documentation, final report and presentation materials |

The proposal also states that all group members participate in requirements discussions, reviews, GitHub collaboration and the final demonstration, and that responsibilities may overlap.

The contributions of all team members were reviewed against available GitHub activity and project evidence, including commits, issues, pull requests, documentation updates and testing records. The review considered each member's assigned responsibilities alongside their documented project activities. The table reflects assigned primary responsibilities; no contribution percentages are invented.

## 12. Future improvement recommendations

The following recommendations are based on the measured gaps and current scope:

| Priority | Recommendation | Rationale |
|---|---|---|
| High | Add unit and integration tests for controllers and repositories, including validation, authorization, database errors and transaction failure paths | Controller and repository line coverage are 27.32% and 28.14% respectively |
| High | Execute and record FR-02, FR-04, FR-10 and FR-13; finish partial checks for FR-06, FR-07, FR-09 and FR-23 | These are outstanding in the RTM baseline |
| High | Perform representative concurrent-user and sustained performance testing with documented environment, dataset and workload | The 20-request sequential p95 is not sufficient to assess NFR-05 to NFR-07 |
| Medium | Test database outage, connection failure, recovery and user-visible error behavior | Reliability evidence for NFR-10 remains limited |
| Medium | Conduct broader browser, desktop and laptop viewport verification and archive the outcomes | Compatibility and responsive evidence should be repeatable |
| Medium | Review and implement CSRF protection and login rate limiting/account lockout before any real deployment | These hardening measures are not implemented |
| Medium | Use an approved, managed session store if the application is ever deployed beyond a local demonstration | The current in-memory session store is not production-suitable |
| Low | Maintain an agreed software-size baseline and complete defect lifecycle counts if future defect-density or defect-removal metrics are required | The current evidence cannot support those metrics reliably |

Any future scope expansion should be approved by the project team/instructor and documented separately. GPS/maps, payments, notifications, external courier APIs and route optimization remain outside the current deliverable.

## 13. Conclusion

ParcelTrack demonstrates an integrated web application for parcel registration, delivery-charge calculation, staff assignment, status management, failed-delivery recording, returns and public tracking. The project combines implementation with requirements and design documentation, GitHub-based collaboration, test planning, automated and database-backed tests, defect correction, retesting and quality measurement.

The available D6/D7 evidence records 47/47 automated test executions passing, four of four documented retests passing, complete functional requirement test mapping and 88.57% execution-backed requirement coverage. At the same time, the evidence identifies requirements that remain Not Run or Partial Pass, incomplete controller/repository coverage and a need for representative performance and reliability testing.

The application and report should therefore be presented as a working academic project prototype with documented quality evidence and explicit limitations—not as a production-hardened courier platform. All Deliverable 8 finalization activities have been completed, including final code verification, clean local setup, application workflow demonstrations, UAT screenshot evidence, contribution verification, documentation review, privacy checks, team acceptance and merging of the final DLV-8 pull request into the `main` branch.

## 14. References and project records

1. *Parcel Dispatch and Tracking System — Course Project Proposal*, Software Quality Engineering, Sukkur IBA University.
2. *Parcel Dispatch and Tracking System — Software Requirements Specification*, updated version in docs/SRS_dlv_2/.
3. *Parcel Dispatch and Tracking System — Software Design Specification*, updated version in docs/SDS_dlv_3/.
4. README.md — repository setup, routes, scripts and limitations.
5. database/schema.sql, database/seed.sql and database/demo-seed.sql — database creation and local demonstration setup.
6. docs/design/ — system architecture, MVC and database design notes.
7. docs/testing/test-plan.md, docs/testing/test-scenarios-and-cases.md, docs/testing/requirements-traceability-matrix.md.
8. docs/testing/test-execution-report.md, docs/testing/system-testing-report.md, docs/testing/defect-log.md, docs/testing/retesting-report.md, docs/testing/uat-report.md.
9. docs/testing/software-quality-metrics-report.md — Deliverable 7 metrics and interpretation.
10. [PR #27 — D6 code corrections](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/27).
11. [PR #28 — D7 software quality metrics report](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/pull/28).
12. [GitHub Actions post-merge verification run 46170026887](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46170026887).

---

## Finalization checklist for Deliverable 8

- [x] Verify the final code baseline and confirm the automated test evidence.
- [x] Run npm run test:db against the guarded parcel_db_test database.
- [x] Perform a clean local setup by following the README.
- [x] Demonstrate Administrator/Courier Clerk, Delivery Staff and Public Customer workflows.
- [x] Capture genuine application screenshots for UAT-01 through UAT-07 and commit them under docs/screenshots/.
- [x] Review individual contributions against GitHub and project evidence.
- [x] Review the final report against the final code baseline and testing records.
- [x] Check screenshots and documentation for real customer information, private/production credentials and session cookies.
- [x] Complete team review and merge the Deliverable 8 pull request into main.
