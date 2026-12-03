PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Branch (
    branch_id INTEGER PRIMARY KEY,
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    postcode TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Staff (
    staff_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    role TEXT CHECK (role IN ('Manager', 'Cashier')),
    branch INTEGER,
    FOREIGN KEY (branch) REFERENCES Branch(branch_id)
);

INSERT OR IGNORE INTO Branch VALUES
    (1, 'Shaw Lane', 'Leeds', 'LS6 5UL'),
    (2, 'City Square', 'Leeds', 'LS1 2ES');

INSERT OR IGNORE INTO Staff VALUES
    (101, 'Tom', NULL, NULL),
    (102, 'Aisha', 'Manager', 1),
    (103, 'Daniel', 'Cashier', 1),
    (104, 'Mei', 'Manager', 2),
    (105, 'Omar', 'Cashier', 2);

UPDATE Staff SET role = 'Manager', branch = 1 WHERE staff_id = 101;

SELECT * FROM Branch;
SELECT * FROM Staff;
