--
-- This script seeds the vehicle_rental database with initial data.
-- It populates the vehicle_types and vehicles tables as requested.
-- Updated to follow task requirements: only 1 vehicle per type
--

-- Ensure the correct database is used
USE vehicle_rental;

-- Insert vehicle types based on wheels (2 for bikes, 4 for cars)
-- These IDs will be used as foreign keys in the vehicles table.
INSERT INTO vehicle_types (id, name, wheels) VALUES
(1, 'Hatchback', 4),
(2, 'SUV', 4),
(3, 'Sedan', 4),
(4, 'Cruiser', 2),
(5, 'Sports', 2);

-- Insert only ONE vehicle for each type as per task requirements
-- This ensures proper booking overlap checking as specified
INSERT INTO vehicles (name, type_id, price_per_day, is_available) VALUES
('Maruti Suzuki Swift', 1, 1500.00, TRUE),           -- One Hatchback
('Mahindra Scorpio', 2, 2500.00, TRUE),             -- One SUV  
('Honda City', 3, 2000.00, TRUE),                   -- One Sedan
('Royal Enfield Classic 350', 4, 1000.00, TRUE),   -- One Cruiser
('KTM RC 390', 5, 1500.00, TRUE);                   -- One Sports bike