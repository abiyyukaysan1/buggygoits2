
PRAGMA foreign_keys = OFF;

DROP TABLE IF EXISTS vehicle_locations;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS route_stops;
DROP TABLE IF EXISTS stops;
DROP TABLE IF EXISTS routes;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL CHECK(role IN ('driver','admin'))
);

CREATE TABLE vehicles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    vehicle_code TEXT NOT NULL UNIQUE,
    plate_number TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'AVAILABLE'
        CHECK(status IN ('AVAILABLE','MAINTENANCE'))
);

CREATE TABLE routes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    color TEXT NOT NULL
);

CREATE TABLE stops (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    lat REAL NOT NULL,
    lng REAL NOT NULL
);

CREATE TABLE route_stops (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    route_id INTEGER NOT NULL REFERENCES routes(id),
    stop_id INTEGER NOT NULL REFERENCES stops(id),
    stop_order INTEGER NOT NULL,
    UNIQUE(route_id, stop_order)
);

CREATE TABLE trips (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    vehicle_id INTEGER NOT NULL REFERENCES vehicles(id),
    driver_id INTEGER NOT NULL REFERENCES users(id),
    route_id INTEGER NOT NULL REFERENCES routes(id),
    start_time TEXT NOT NULL,
    end_time TEXT,
    status TEXT NOT NULL CHECK(status IN ('ACTIVE','COMPLETED'))
);

CREATE TABLE vehicle_locations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    trip_id INTEGER NOT NULL REFERENCES trips(id),
    lat REAL NOT NULL,
    lng REAL NOT NULL,
    recorded_at TEXT NOT NULL,
    source TEXT NOT NULL DEFAULT 'GPS',
    progress_m REAL
);

INSERT INTO users VALUES
(1, 'Pak Budi', 'driver1', '494d022492052a06f8f81949639a1d148c1051fa3d4e4688fbd96efe649cd382', 'driver'),
(2, 'Pak Andi', 'driver2', '494d022492052a06f8f81949639a1d148c1051fa3d4e4688fbd96efe649cd382', 'driver');

INSERT INTO vehicles VALUES
(1, 'BG-01', 'L 1001 IT', 'AVAILABLE'),
(2, 'BG-02', 'L 1002 IT', 'AVAILABLE'),
(3, 'BG-03', 'L 1003 IT', 'MAINTENANCE');

INSERT INTO routes VALUES
(1, 'Rute A: Pusat Kampus', '#155bdc'),
(2, 'Rute B: Asrama & Fasilitas', '#d69a0a'),
(3, 'Rute C: Teknologi & Riset', '#00857d');

INSERT INTO stops VALUES
(1, 'Bundaran ITS', -7.278941, 112.790371),
(2, 'Teknik Lingkungan', -7.280415, 112.792936),
(3, 'Rektorat', -7.28155, 112.79432),
(4, 'Masjid Manarul Ilmi', -7.282376, 112.792771),
(5, 'Asrama Mahasiswa', -7.288285, 112.79284),
(6, 'GOR ITS', -7.286823, 112.793238),
(7, 'Kantin Pusat', -7.284102, 112.793797),
(8, 'Pusat Robotika', -7.276632, 112.797994),
(9, 'Pusat Riset', -7.28108, 112.797504),
(10, 'Teknik Kimia', -7.282519, 112.796703),
(11, 'Perpustakaan ITS', -7.282038, 112.79562);

INSERT INTO route_stops VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 1, 3, 3),
(4, 1, 4, 4),
(5, 2, 5, 1),
(6, 2, 6, 2),
(7, 2, 7, 3),
(8, 2, 3, 4),
(9, 3, 8, 1),
(10, 3, 9, 2),
(11, 3, 10, 3),
(12, 3, 11, 4);

CREATE INDEX idx_loc_trip
ON vehicle_locations(trip_id, recorded_at);

PRAGMA foreign_keys = ON;
