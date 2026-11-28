# ParcelTrack — Parcel Dispatch and Tracking System

ParcelTrack is a web-based application for managing parcel bookings, delivery staff assignments, shipment status updates, and public parcel tracking. It is being developed as a Software Quality Engineering (SQE) course project.

> **Implementation status:** This README describes the implementation and setup available in the repository. It distinguishes implemented functionality from setup requirements and known limitations. The application is intended for local development and academic demonstration, not production deployment.

## 1. Problem Statement

Small courier operations may manage parcel bookings and deliveries through paper registers or disconnected records. This can make it difficult to calculate consistent delivery charges, assign parcels to delivery staff, keep a reliable shipment history, and communicate delivery progress to customers.

ParcelTrack centralizes these activities in one application. Staff can register and manage parcels, while customers can use a tracking number to view the current shipment status and recorded tracking history without creating an account.

## 2. Main Features

### Administrator / Courier Clerk

- Sign in to the staff area using a username or email address and password.
- View the administrator dashboard and parcel list.
- Register a parcel with sender, receiver, address, weight, distance, and delivery-type information.
- Request a delivery-charge quote using the configured pricing rules.
- Generate a unique tracking number when a parcel is registered.
- View parcel details and shipment history.
- Assign a parcel to delivery staff.
- Update parcel status and initiate a return for an eligible parcel.

### Delivery Staff (Rider)

- Sign in to the delivery staff area.
- View parcels assigned to the signed-in staff member.
- Open assigned delivery details and view shipment history and delivery attempts.
- Update permitted delivery statuses and record a failed-delivery reason when required.

### Customer

- Open the public tracking page without signing in.
- Search using a tracking number in the format `PT-000001`.
- View the current parcel status and timestamped shipment history.

### Shipment Statuses

The database and status workflow define these statuses:

`Booked` → `Assigned` → `Dispatched` → `Out for Delivery` → `Delivered`

The workflow also supports `Delivery Failed`, `Return Initiated`, `Return in Transit`, and `Returned to Sender`, subject to the permitted transitions implemented by the application.

### Current Delivery Types

The current application code accepts `STANDARD`, `EXPRESS`, and `SAME_DAY`. The corresponding pricing rules must exist in the `pricing_rules` database table for charge calculation and parcel registration to work.

## 3. Technology Stack

| Area | Technology |
|---|---|
| Runtime | Node.js |
| Backend framework | Express.js |
| Server-rendered frontend | EJS |
| Frontend | HTML, CSS, JavaScript |
| Database | MySQL |
| Database driver | `mysql2` (promise API) |
| Authentication | Express sessions and `bcryptjs` password verification |
| Environment configuration | `dotenv` |
| Automated testing | Jest |
| HTTP testing | Supertest |
| Version control | Git and GitHub |

The application uses a layered structure:

`Routes → Controllers → Services → Repositories → MySQL`

EJS templates are stored in `src/views`, and browser assets are served from `public`.

## 4. Repository Structure

The following is the current high-level structure of the `main` branch. Some placeholder directories are retained for future development.

```text
Parcel-Dispatch-and-Tracking-System/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   └── pull_request_template.md
├── database/
│   ├── generate-hash.js
│   ├── schema.sql
│   ├── seed.sql
│   ├── demo-seed.sql
│   ├── test-connection.js
│   ├── test-parcel-repository.js
│   └── test-repositories.js
├── docs/
│   ├── BACKEND.md
│   ├── SDS_dlv_3/
│   ├── SRS_dlv_2/
│   ├── design/
│   ├── project_proposal/
│   ├── testing/
│   ├── final-report/
│   ├── screenshots/
│   └── workflow-notes.md
├── public/
│   ├── css/
│   ├── images/
│   │   └── logo.png
│   └── js/
├── src/
│   ├── app.js
│   ├── server.js
│   ├── config/
│   │   └── db.js
│   ├── controllers/
│   ├── middleware/
│   ├── models/          # Placeholder directory at present
│   ├── repositories/
│   ├── routes/
│   ├── services/
│   ├── validators/      # Placeholder directory at present
│   └── views/
│       ├── admin/
│       ├── partials/
│       └── staff/
├── scripts/
│   └── run-database-tests.js
├── test/
│   ├── app.test.js
│   ├── controllers/
│   ├── services/
│   ├── repositories/
│   ├── routes/
│   └── database/
├── .gitignore
├── AGENTS.md
├── LICENSE
├── package.json
├── package-lock.json
├── .env.example
└── README.md
```

### Important source files

- `src/app.js` — configures Express, sessions, EJS, static assets, and route mounting.
- `src/server.js` — starts the HTTP server.
- `src/config/db.js` — creates the MySQL connection pool.
- `src/routes/` — authentication, admin, parcel, staff, and tracking routes.
- `src/controllers/` — handles request processing and view rendering.
- `src/services/` — charge calculation, status workflow, tracking-number generation, and input validation.
- `src/repositories/` — SQL queries and database operations.
- `database/schema.sql` — creates the database tables.
- `database/seed.sql` — inserts development users and delivery-staff profiles.
- `database/demo-seed.sql` — inserts clearly labelled synthetic pricing rules for a local demonstration without overwriting existing configured rules.
- `scripts/run-database-tests.js` — prepares the guarded `parcel_db_test` database and runs the MySQL-backed workflow suite.
- `test/` — Jest/Supertest application, controller, service, repository, route, and database test suites.

## 5. Prerequisites

Install the following software before setting up the project:

- **Node.js** and npm. Use a currently supported Node.js LTS release.
- **MySQL Server** with the MySQL command-line client, or a local MySQL package such as XAMPP.
- **Git**.

The database connection in `src/config/db.js` defaults to `localhost:3307`, user `root`, an empty password, and database `parcel_db`. Change the values in `.env` to match your local MySQL installation.

## 6. Installation and Local Setup

### Step 1 — Clone the repository

```bash
git clone https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System.git
cd Parcel-Dispatch-and-Tracking-System
```

### Step 2 — Install dependencies

```bash
npm install
```

### Step 3 — Configure environment variables

Create a local `.env` file in the project root. Copy `.env.example` and edit the values for your machine.

**Windows PowerShell:**

```powershell
Copy-Item .env.example .env
```

**macOS / Linux / Git Bash:**

```bash
cp .env.example .env
```

Use the following configuration as the `.env.example` template:

```dotenv
# Application
PORT=3000
NODE_ENV=development
SESSION_SECRET=replace_with_a_long_random_local_secret

# MySQL connection
DB_HOST=localhost
DB_PORT=3307
DB_USER=root
DB_PASSWORD=
DB_NAME=parcel_db
```

| Variable | Purpose | Current default / example |
|---|---|---|
| `PORT` | HTTP port used by the application | `3000` |
| `NODE_ENV` | Runtime environment; controls production cookie/error behavior | `development` |
| `SESSION_SECRET` | Secret used to sign the session cookie | Set a private local value; do not commit it |
| `DB_HOST` | MySQL server host | `localhost` |
| `DB_PORT` | MySQL server port | `3307` |
| `DB_USER` | MySQL username | `root` |
| `DB_PASSWORD` | MySQL password | Empty for a default local XAMPP root account; set your own value if required |
| `DB_NAME` | Database name | `parcel_db` |

`src/config/db.js` contains defaults for the database variables and `src/server.js` defaults the application port to `3000`. Set `SESSION_SECRET` in your local `.env` even though the current application code has a development fallback. Do not use that fallback or a sample value for a deployed environment.

The repository ignores `.env` and explicitly allows `.env.example` to be committed. Never put a real database password, production session secret, or private credential in `.env.example` or in Git.

### Step 4 — Create the database schema

Make sure your MySQL service is running. From the repository root, run:

```bash
mysql -h localhost -P 3307 -u root -p < database/schema.sql
```

Enter your MySQL password when prompted. If your local MySQL root account has no password, press Enter when prompted. If your MySQL service uses port `3306` or another port, replace `3307` with that port and set the same value in `.env`.

`database/schema.sql` creates the `parcel_db` database and the application's tables, including:

- `users`
- `delivery_staff`
- `pricing_rules`
- `parcels`
- `shipment_history`
- `delivery_attempts`
- `parcel_returns`

### Step 5 — Insert development seed data

Run the seed script after the schema has been created:

```bash
mysql -h localhost -P 3307 -u root -p < database/seed.sql
```

The seed script creates the development administrator and delivery-staff accounts described in the **Development Login Accounts** section below. Run this seed script only once on a fresh database unless you have intentionally cleared the existing seed records; it does not use duplicate-safe inserts.

> **Pricing setup for a local demonstration:** `database/seed.sql` creates development users and staff profiles but intentionally does not invent official courier tariffs. To make quoting and parcel registration demonstrable on a fresh local database, run the separate `database/demo-seed.sql` script:
>
> ```bash
> mysql -h localhost -P 3307 -u root -p < database/demo-seed.sql
> ```
>
> The script inserts synthetic example rates for STANDARD, EXPRESS, and SAME_DAY. These values are for academic demonstration only and are **not approved or production courier prices**. It uses `INSERT IGNORE`, so existing pricing rows are preserved. Replace or configure the values only when the project team has agreed on the actual rates.

### Step 6 — Start the application

```bash
npm start
```

The server starts at:

```text
http://localhost:3000
```

If you changed `PORT` in `.env`, open the corresponding port instead. To confirm that the server is responding, visit `http://localhost:3000/health`; the endpoint returns a JSON response with the status `ok`.

## 7. Development Login Accounts

The current `database/seed.sql` creates the following active development accounts. All seeded accounts use the same sample password listed below.

| Role | Login email | Password |
|---|---|---|
| Administrator | `admin@parcel.test` | `Password@123` |
| Delivery Staff | `ali@parcel.test` | `Password@123` |
| Delivery Staff | `sara@parcel.test` | `Password@123` |

Open `http://localhost:3000/login` and sign in using either the account's **username or email address**, together with its password. The login form accepts both identifiers.

An inactive test staff account (`old@parcel.test`) is also present in the seed data and cannot be used to sign in.

> These are public development/demo credentials only. Do not reuse them outside a local test database. Change or remove seeded passwords before any deployment.

## 8. Application Routes and Access Roles

| Method | Route | Access | Purpose |
|---|---|---|---|
| `GET` | `/` | Public | Home page and tracking entry point |
| `GET` | `/about` | Public | About page |
| `GET` | `/health` | Public | Application health/liveness response |
| `GET` | `/login` | Public | Display staff login form |
| `POST` | `/login` | Public | Authenticate staff using username or email and password |
| `POST` | `/logout` | Authenticated staff | Destroy the staff session and log out |
| `GET` | `/track` | Public | Display tracking form |
| `GET` | `/track?trackingNumber=PT-000001` | Public | Search for a parcel and display its status/history |
| `GET` | `/admin/dashboard` | Administrator | Display admin dashboard |
| `GET` | `/parcels` | Administrator | List and filter parcels |
| `GET` | `/parcels/new` | Administrator | Display parcel registration form |
| `POST` | `/parcels/quote` | Administrator | Calculate a parcel delivery-charge quote |
| `POST` | `/parcels` | Administrator | Register a parcel |
| `GET` | `/parcels/:id` | Administrator | Display parcel details and actions |
| `POST` | `/parcels/:id/assign` | Administrator | Assign delivery staff to a parcel |
| `POST` | `/parcels/:id/status` | Administrator | Update parcel status |
| `POST` | `/parcels/:id/return` | Administrator | Initiate a parcel return |
| `GET` | `/staff` | Delivery Staff | Display the signed-in staff member's deliveries |
| `GET` | `/staff/parcels/:id` | Assigned Delivery Staff | Display details for a parcel assigned to that staff member |
| `POST` | `/staff/parcels/:id/status` | Assigned Delivery Staff | Update the delivery status of an assigned parcel |

The tracking search sends the tracking number as the `trackingNumber` query parameter. There is no `/track/:trackingNumber` route in the current implementation.

Customers do not have accounts or a customer dashboard. Public tracking is read-only and displays the parcel's tracking number, current status, and shipment-status history rather than staff login details.

## 9. Running Tests

Install dependencies first:

```bash
npm install
```

### Regular Jest and Supertest suite

Run:

```bash
npm test
```

This command runs Jest with coverage enabled (`jest --coverage`). The suite includes application, controller, service, repository, and route checks. The database-backed workflow suite is intentionally skipped by this command and must be run separately.

### MySQL-backed workflow integration suite

Make sure MySQL is running and `.env` contains valid connection settings. Then run:

```bash
npm run test:db
```

The script creates or updates the guarded `parcel_db_test` database, applies the project schema, seeds test-only accounts and synthetic test pricing, and runs `test/database/parcelWorkflow.integration.test.js`. The runner validates the database name before making changes. Do not change its target to `parcel_db` or any database containing real or important data.

### Recorded verification baseline

The Deliverable 6 / Deliverable 7 evidence records:
- Regular suite: 38 passed, 0 failed.
- Separate MySQL-backed suite: 9 passed, 0 failed.
- Combined: 47 passed, 0 failed in the documented CI run.
- D8 branch verification: [PR CI run 46188806139](https://github.com/ShaheerAhmedSiddiqui/Parcel-Dispatch-and-Tracking-System/actions/runs/46188806139) also passed the regular 38-test suite and the separate 9-test MySQL workflow suite (47 passed, 0 failed combined).

These are recorded results for the referenced CI runs, not a guarantee that tests will pass on every developer machine. A local clean setup and browser demonstration are still required for final release evidence. Re-run both commands after local changes and review the Jest output and coverage summary. See `docs/testing/` for the test plan, execution reports, defect records, retesting evidence, requirements traceability matrix, UAT record, and software quality metrics report.

The package does not define `test:unit`, `test:integration`, or `dev` scripts. Use only the scripts actually listed in `package.json`.

### Database connection diagnostic

To check the configured MySQL connection, run:

```bash
node database/test-connection.js
```

This is a diagnostic script; it is not a substitute for either Jest test command.

## 10. Screenshots

The current repository contains the ParcelTrack logo at `public/images/logo.png`, but the final Deliverable 8 screenshot set has not yet been captured. Follow `docs/screenshots/README.md` for the required evidence list, filenames and privacy precautions. Capture images from the actual locally running application using synthetic/demo data; do not substitute mockups or fabricated screenshots. After adding the image files, embed the real captures here using relative Markdown image links. Do not include real customer contact details, passwords, session cookies, or other private information.

## 11. Current Limitations and Development Notes

- The standard development seed does not contain official pricing rules. `database/demo-seed.sql` provides synthetic demonstration rates only; formal tariff values must be agreed by the project team.
- Staff login accepts either username or email and password.
- Automated tests cover multiple application layers, but coverage is not complete. The Deliverable 7 report records 45.84% Jest line coverage, with controllers and repositories identified as priority areas for additional tests.
- There is no dedicated `test:unit`, `test:integration`, or `dev` npm script in the current `package.json`; use `npm test` and `npm run test:db`.
- The current implementation uses the default in-memory Express session store. This is suitable only for a local demonstration, not a production deployment.
- CSRF protection and login rate limiting/account lockout are not currently implemented.
- Actual application screenshots still need to be captured and committed under `docs/screenshots/`; see `docs/screenshots/README.md`.

## 12. Project Scope

The application focuses on parcel registration, configurable delivery-charge calculation, staff assignment, shipment status management, failed-delivery recording, return initiation, and public tracking.

The project scope does not include live GPS tracking, interactive maps, online payments, real-time notifications, external courier API integrations, or advanced route optimization.

## 13. Project Team

| Team member | Responsibility |
|---|---|
| Shaheer Ahmed Siddiqui | Development |
| Lakesh Kumar | Testing and Evaluation (QA) |
| Safeer Ahmed Mirani | Documentation |

## 14. Project Documentation

Project documents are maintained in the `docs/` directory:

- **SRS:** `docs/SRS_dlv_2/`
- **Software Design Specification:** `docs/SDS_dlv_3/`
- **Project proposal:** `docs/project_proposal/`
- **Design documents:** `docs/design/`
- **Backend implementation notes:** `docs/BACKEND.md`
- **GitHub workflow notes:** `docs/workflow-notes.md`
- **Software testing and quality reports:** `docs/testing/`, including the final Deliverable 7 software quality metrics report.
- **Final project report:** `docs/final-report/ParcelTrack_Final_Project_Report.md` (Deliverable 8 draft; pending team review and final evidence).
- **Screenshot evidence checklist:** `docs/screenshots/README.md`.

## 15. License

This project is distributed under the MIT License. See [LICENSE](LICENSE) for details.

---

**Course:** Software Quality Engineering  
**Project:** Parcel Dispatch and Tracking System (ParcelTrack)
