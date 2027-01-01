-- Test the integrity constraints (both statements must fail)
INSERT INTO FACILITY (facility_id, facility_name, type_id, location_id,
       open_time, close_time, status)
VALUES (40, 'Test Room', 1, 2, '09:00', '17:00', 'Closed Today');
INSERT INTO FACILITY (facility_id, facility_name, type_id, location_id,
       open_time, close_time)
VALUES (41, 'Test Room', 1, 99, '09:00', '17:00');
