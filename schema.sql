-- All data is fictitious.
CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT NOT NULL);
CREATE TABLE tickets (
  id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  subject TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('open','pending','solved')),
  opened_on DATE NOT NULL,
  solved_on DATE
);
INSERT INTO customers VALUES (1,'Sample Market'),(2,'Demo Store'),(3,'Test Bakery');
INSERT INTO tickets VALUES
 (1,1,'Printer not responding','solved','2026-11-02','2026-11-02'),
 (2,1,'Report shows wrong total','open','2026-11-10',NULL),
 (3,2,'Cannot log in','solved','2026-11-03','2026-11-05'),
 (4,2,'Slow checkout screen','pending','2026-11-12',NULL),
 (5,3,'Duplicate product code','open','2026-11-15',NULL);
