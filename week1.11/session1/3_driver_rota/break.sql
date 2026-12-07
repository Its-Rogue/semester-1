-- Driver rota normalization
-- Run this on copy_for_breaking.db, not the original driver_rota.db.

PRAGMA foreign_keys = ON;

CREATE TABLE zone_managers (
    manager_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    phone TEXT
);

CREATE TABLE zones (
    zone TEXT PRIMARY KEY,
    manager_id INTEGER NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES zone_managers(manager_id)
);

CREATE TABLE vehicles (
    vehicle_reg TEXT PRIMARY KEY,
    vehicle_type TEXT NOT NULL
);

CREATE TABLE drivers (
    driver_id INTEGER PRIMARY KEY,
    driver_name TEXT NOT NULL,
    driver_phone TEXT,
    vehicle_reg TEXT,
    FOREIGN KEY (vehicle_reg) REFERENCES vehicles(vehicle_reg)
);

CREATE TABLE shifts (
    driver_id INTEGER NOT NULL,
    shift_date TEXT NOT NULL,
    zone TEXT NOT NULL,
    PRIMARY KEY (driver_id, shift_date),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
    FOREIGN KEY (zone) REFERENCES zones(zone)
);

CREATE TABLE driver_zones (
    driver_id INTEGER NOT NULL,
    zone TEXT NOT NULL,
    PRIMARY KEY (driver_id, zone),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
    FOREIGN KEY (zone) REFERENCES zones(zone)
);

-- Populate the normalized tables from the unnormalized rota.
INSERT INTO zone_managers (manager_id, name, phone)
SELECT 1, 'Dan Okafor', '0113 496 0101'
WHERE EXISTS (SELECT 1 FROM driver_rota WHERE zone_manager = 'Dan Okafor');

INSERT INTO zone_managers (manager_id, name, phone)
SELECT 2, 'Sara Lim', '0113 496 0202'
WHERE EXISTS (SELECT 1 FROM driver_rota WHERE zone_manager = 'Sara Lim');

INSERT INTO zone_managers (manager_id, name, phone)
SELECT 3, 'Jo Mensah', '0113 496 0303'
WHERE EXISTS (SELECT 1 FROM driver_rota WHERE zone_manager = 'Jo Mensah');

INSERT OR IGNORE INTO zones (zone, manager_id)
SELECT DISTINCT r.zone,
       CASE r.zone_manager
            WHEN 'Dan Okafor' THEN 1
            WHEN 'Sara Lim' THEN 2
            WHEN 'Jo Mensah' THEN 3
       END
FROM driver_rota r
WHERE r.zone IS NOT NULL;

INSERT OR IGNORE INTO vehicles (vehicle_reg, vehicle_type)
SELECT DISTINCT vehicle_reg, vehicle_type
FROM driver_rota
WHERE vehicle_reg IS NOT NULL;

INSERT OR IGNORE INTO drivers (driver_id, driver_name, driver_phone, vehicle_reg)
SELECT DISTINCT driver_id, driver_name, driver_phone, vehicle_reg
FROM driver_rota;

INSERT OR IGNORE INTO shifts (driver_id, shift_date, zone)
SELECT DISTINCT driver_id, shift_date, zone
FROM driver_rota
WHERE zone IS NOT NULL;

-- Split the zones_covered list into one row per driver and zone.
WITH RECURSIVE
split(driver_id, zone, rest) AS (
    SELECT driver_id,
           TRIM(substr(zones_covered, 1, instr(zones_covered || ',', ',') - 1)),
           TRIM(substr(zones_covered, instr(zones_covered || ',', ',') + 1))
    FROM driver_rota
    WHERE zones_covered IS NOT NULL
    UNION ALL
    SELECT driver_id,
           TRIM(substr(rest, 1, instr(rest || ',', ',') - 1)),
           TRIM(substr(rest, instr(rest || ',', ',') + 1))
    FROM split
    WHERE rest <> ''
)
INSERT OR IGNORE INTO driver_zones (driver_id, zone)
SELECT DISTINCT driver_id, zone
FROM split
WHERE zone <> '';

-- A driver can now exist even before they have a shift.
INSERT OR IGNORE INTO drivers (driver_id, driver_name)
VALUES (9, 'Leo Grant');
