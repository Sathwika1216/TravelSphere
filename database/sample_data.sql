-- TravelSphere Sample Database Records
-- Issue #7: Database Design and System Testing

PRAGMA foreign_keys = ON;

-- Sample Users
INSERT INTO users (user_id, name, email) VALUES
(1, 'Sai', 'sai@example.com'),
(2, 'Asha', 'asha@example.com'),
(3, 'Rohan', 'rohan@example.com');

-- Sample Trips
INSERT INTO trips
(trip_id, user_id, destination, days, budget, interests)
VALUES
(1, 1, 'Goa', 3, 15000, 'Beaches, Food'),
(2, 2, 'Hyderabad', 2, 25000, 'History, Food'),
(3, 3, 'Wayanad', 4, 20000, 'Nature, Adventure');

-- Sample Travellers
INSERT INTO travellers (traveller_id, trip_id, traveller_name)
VALUES
(1, 1, 'Sai'),
(2, 1, 'Asha'),
(3, 1, 'Rohan'),
(4, 2, 'Asha'),
(5, 2, 'Meera'),
(6, 3, 'Rohan');

-- Sample Itineraries
INSERT INTO itineraries (itinerary_id, trip_id, itinerary_data)
VALUES
(1, 1, '{"destination":"Goa","days":3,"activities":["Beach visit","Water sports","Local food"]}'),
(2, 2, '{"destination":"Hyderabad","days":2,"activities":["Charminar","Golconda Fort","Food tour"]}'),
(3, 3, '{"destination":"Wayanad","days":4,"activities":["Trekking","Waterfalls","Nature exploration"]}');

-- Sample Cost Breakdowns
INSERT INTO cost_breakdowns
(cost_id, trip_id, transport, accommodation, food,
 activities, total, per_person)
VALUES
(1, 1, 5250, 4500, 3000, 2250, 15000, 5000),
(2, 2, 8750, 7500, 5000, 3750, 25000, 12500),
(3, 3, 7000, 6000, 4000, 3000, 20000, 20000);
