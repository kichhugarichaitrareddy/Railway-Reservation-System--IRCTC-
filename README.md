# RailConnect — Railway Reservation System (IRCTC)

A responsive, browser-based academic prototype for the DBMS PBL project. It demonstrates the main workflow described in the report: train search, passenger reservation, PNR retrieval, cancellation/refund recording and booking statistics.

## Run locally
1. Download or clone this repository.
2. Open `index.html` in Chrome, Edge or Firefox.
3. Search a sample route, book a demo ticket, and retrieve it using the generated PNR.

No installation or build step is required.

## GitHub Pages deployment
1. Create a GitHub repository (for example, `Railway-Reservation-System`).
2. Upload **all files and folders** from this project. Keep `index.html` in the repository root.
3. Open **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Select `main` and `/ (root)`, then Save.
6. Wait for GitHub Pages to publish the site. The URL will be shown in the Pages section.

## Database
The `database/` folder contains:
- `schema.sql` — creates the nine relational tables from the report.
- `sample_data.sql` — inserts sample users, stations, trains, schedules, passengers, reservations, payments and cancellations.

Run these scripts in MySQL Workbench in the listed order.

## Important prototype note
This is a **front-end demonstration**. Browser bookings are stored in that browser's `localStorage`; they are not sent to MySQL. The included MySQL scripts demonstrate the relational database design separately. Login and payment are simulated; do not enter real passwords or payment information. No real IRCTC connection, live train availability, payment processing, or valid railway ticket issuance is provided.

## Main database entities
Users, Stations, Trains, Train_Schedules, Passengers, Reservations, Reservation_Passengers, Payments and Cancellations.

## Technology
HTML5 · CSS3 · JavaScript · MySQL 8.x (database scripts)
