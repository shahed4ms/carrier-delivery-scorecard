CREATE TABLE shipments (
    order_id INTEGER PRIMARY KEY,
    carrier TEXT NOT NULL,
    promised_on TEXT NOT NULL,
    delivered_on TEXT
);

INSERT INTO shipments VALUES
    (1, 'North', '2026-11-25', '2026-11-25'),
    (2, 'North', '2026-11-26', '2026-11-28'),
    (3, 'North', '2026-11-28', NULL),
    (4, 'South', '2026-11-30', NULL),
    (5, 'South', '2026-11-28', '2026-12-01');
