-- TravelSphere Database Schema
-- Proposed database design for Issue #7
-- SQLite compatible

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS trips (
    trip_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    destination TEXT NOT NULL,
    days INTEGER NOT NULL CHECK (days BETWEEN 1 AND 30),
    budget REAL NOT NULL CHECK (budget >= 100),
    interests TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE IF NOT EXISTS travellers (
    traveller_id INTEGER PRIMARY KEY AUTOINCREMENT,
    trip_id INTEGER NOT NULL,
    traveller_name TEXT NOT NULL,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS itineraries (
    itinerary_id INTEGER PRIMARY KEY AUTOINCREMENT,
    trip_id INTEGER NOT NULL,
    itinerary_data TEXT NOT NULL,
    generated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS cost_breakdowns (
    cost_id INTEGER PRIMARY KEY AUTOINCREMENT,
    trip_id INTEGER NOT NULL UNIQUE,
    transport REAL NOT NULL DEFAULT 0,
    accommodation REAL NOT NULL DEFAULT 0,
    food REAL NOT NULL DEFAULT 0,
    activities REAL NOT NULL DEFAULT 0,
    total REAL NOT NULL,
    per_person REAL NOT NULL,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
        ON DELETE CASCADE
);
