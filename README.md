# Carrier Delivery Scorecard

A SQLite report that compares on-time, late, overdue and pending shipments by carrier using synthetic data. It uses a parameterized cutoff and conditional aggregation.

Run `python3 report.py 2026-11-30`. North reports 1 on time, 1 late, 1 overdue and 0 pending. South reports 0 on time, 0 late, 1 overdue and 1 pending.

Shipments due on the cutoff remain pending until the next day. Deliveries after the cutoff are ignored. The demo assumes all orders existed at the cutoff and uses calendar dates.

**Resume bullet:** Built a parameterized SQLite carrier scorecard and tested due-date and future-delivery boundaries.
