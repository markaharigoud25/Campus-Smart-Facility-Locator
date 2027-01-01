-- Query 1: Row count of every table (database summary)
SELECT 'CAMPUS_LOCATION' AS table_name, COUNT(*) AS total_rows FROM CAMPUS_LOCATION
UNION ALL SELECT 'FACILITY_TYPE', COUNT(*) FROM FACILITY_TYPE
UNION ALL SELECT 'FACILITY', COUNT(*) FROM FACILITY
UNION ALL SELECT 'MENU_ITEM', COUNT(*) FROM MENU_ITEM
UNION ALL SELECT 'CANTEEN_DISTANCE', COUNT(*) FROM CANTEEN_DISTANCE
UNION ALL SELECT 'SEARCH_LOG', COUNT(*) FROM SEARCH_LOG;

-- Query 2: Locate a facility by name (where is the library?)
SELECT facility_name, location_name, floor_no, room_no, open_time, close_time
FROM   VW_FACILITY_DETAILS
WHERE facility_name LIKE '%Library%';

-- Query 3: List all facilities available in Block B
SELECT facility_name, type_name, floor_no, room_no
FROM   VW_FACILITY_DETAILS
WHERE location_name = 'Block B'
ORDER BY floor_no, room_no;

-- Query 4: Find all laboratories with their block, room and capacity
SELECT facility_name, location_name, room_no, capacity
FROM   VW_FACILITY_DETAILS
WHERE type_name = 'Laboratory'
ORDER BY location_name, facility_name;

-- Query 5: Display the menu of Canteen 1 (available items only)
SELECT m.item_name, m.category, m.price
FROM   MENU_ITEM m
JOIN   FACILITY f ON m.facility_id = f.facility_id
WHERE f.facility_name = 'Canteen 1' AND m.is_available = 'Y'
ORDER BY m.category, m.item_name;

-- Query 6: Facilities open at 18:00 (excluding water points)
SELECT facility_name, location_name, open_time, close_time
FROM   VW_FACILITY_DETAILS
WHERE open_time <= '18:00' AND close_time >= '18:00'
  AND type_name <> 'Drinking Water Point'
ORDER BY location_name, facility_name;

-- Query 7: Number of facilities in each campus location
SELECT l.location_name, COUNT(f.facility_id) AS total_facilities
FROM   CAMPUS_LOCATION l
LEFT JOIN FACILITY f ON l.location_id = f.location_id
GROUP BY l.location_id, l.location_name
ORDER BY l.location_id;

-- Query 8: Nearest canteen from every block and the hostel
SELECT l.location_name AS from_location, c.location_name AS nearest_canteen,
       d.distance_m AS distance_in_metres
FROM   CANTEEN_DISTANCE d
JOIN   CAMPUS_LOCATION l ON d.location_id = l.location_id
JOIN   CAMPUS_LOCATION c ON d.canteen_id = c.location_id
WHERE d.distance_m = (SELECT MIN(distance_m) FROM CANTEEN_DISTANCE
                       WHERE location_id = d.location_id)
ORDER BY l.location_id;

-- Query 9: Budget items costing less than Rs. 30 in both canteens
SELECT f.facility_name AS canteen, m.item_name, m.price
FROM   MENU_ITEM m
JOIN   FACILITY f ON m.facility_id = f.facility_id
WHERE m.price < 30 AND m.is_available = 'Y'
ORDER BY m.price, f.facility_name;

-- Query 10: Top 5 most searched facilities
SELECT f.facility_name, COUNT(*) AS times_searched
FROM   SEARCH_LOG s
JOIN   FACILITY f ON s.facility_id = f.facility_id
GROUP BY f.facility_id, f.facility_name
ORDER BY times_searched DESC, f.facility_name
LIMIT 5;

-- Query 11: Facilities that are not currently open
SELECT facility_name, location_name, room_no, status
FROM   VW_FACILITY_DETAILS
WHERE status <> 'Open';

-- Insert a new facility
INSERT INTO FACILITY (facility_id, facility_name, type_id, location_id,
       floor_no, room_no, capacity, open_time, close_time, status)
VALUES (39, 'Language Lab', 2, 5, 1, 'E-110', 60, '09:00', '17:00', 'Open');

-- Update the status of a facility




UPDATE FACILITY
SET    status = 'Open'
WHERE facility_id = 19;
