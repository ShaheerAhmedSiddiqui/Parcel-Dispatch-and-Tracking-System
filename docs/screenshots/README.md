# ParcelTrack Screenshot Evidence

This directory stores screenshots captured from the **actual locally running application** for Deliverable 8. Do not create illustrative or mock screenshots and present them as application evidence.

## Capture requirements

- Run the application against a local demonstration database containing synthetic data.
- Use the demo administrator and rider accounts documented in the project README.
- Capture the full browser window at a readable desktop resolution.
- Keep the browser address bar visible where it helps identify the page/route.
- Do not expose real customer names, contact numbers, addresses, passwords, session cookies, or other private data.
- Use the same synthetic parcel and tracking number consistently across related workflow screenshots.
- Save PNG files with the filenames below; update this checklist if a screenshot is intentionally not captured.

## Required application screenshots

| File | Screen / workflow | What the evidence should show |
|---|---|---|
| `01-public-home.png` | Public home page | ParcelTrack landing page and tracking form |
| `02-staff-login.png` | Staff login | Username/email and password login form |
| `03-admin-dashboard.png` | Administrator dashboard | Dashboard summary and navigation |
| `04-parcel-registration.png` | Register parcel | Synthetic parcel form and delivery-charge quote |
| `05-parcel-details-assignment.png` | Parcel details | Registered parcel, tracking number, shipment history and staff assignment |
| `06-rider-dashboard.png` | Delivery Staff dashboard | Assigned parcel visible to the signed-in rider |
| `07-rider-delivery-update.png` | Delivery detail/status | Permitted status update or failed-delivery reason workflow |
| `08-public-tracking-result.png` | Public tracking result | Tracking number, current status and timestamped history; no staff/private details |
| `09-parcel-return-workflow.png` | Return workflow | Return initiation and completed/returned state, where demonstrable |

## Test evidence

Automated test output, GitHub Actions run links, test reports, defect records and quality metrics are maintained under `docs/testing/`. Do not paste fabricated terminal output into this directory. Add screenshots of test execution only when captured from an actual run.

## Evidence status

At creation of this checklist, no new application screenshots have been captured for Deliverable 8. Add the image files above after running the application locally and update the final report to reference only files that exist.
