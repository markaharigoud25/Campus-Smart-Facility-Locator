PRAGMA foreign_keys = ON;

CREATE TABLE CAMPUS_LOCATION (
    location_id    INTEGER PRIMARY KEY,
    location_name VARCHAR(30) NOT NULL UNIQUE,
    location_type VARCHAR(20) NOT NULL
                   CHECK (location_type IN ('Academic Block','Hostel','Canteen')),
    top_floor      INTEGER NOT NULL,
    description    VARCHAR(60)
);

CREATE TABLE FACILITY_TYPE (
    type_id        INTEGER PRIMARY KEY,
    type_name      VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE FACILITY (
    facility_id    INTEGER PRIMARY KEY,
    facility_name VARCHAR(50) NOT NULL,
    type_id        INTEGER NOT NULL REFERENCES FACILITY_TYPE(type_id),
    location_id    INTEGER NOT NULL REFERENCES CAMPUS_LOCATION(location_id),
    floor_no       INTEGER DEFAULT 0,
    room_no        VARCHAR(10),
    capacity       INTEGER,
    open_time      VARCHAR(5) NOT NULL,
    close_time     VARCHAR(5) NOT NULL,
    status         VARCHAR(20) DEFAULT 'Open'
                   CHECK (status IN ('Open','Closed','Under Maintenance'))
);

CREATE TABLE MENU_ITEM (
    item_id        INTEGER PRIMARY KEY,
    facility_id    INTEGER NOT NULL REFERENCES FACILITY(facility_id),
    item_name      VARCHAR(40) NOT NULL,
    category       VARCHAR(20),
    price          DECIMAL(6,2) NOT NULL CHECK (price > 0),
    is_available   CHAR(1) DEFAULT 'Y' CHECK (is_available IN ('Y','N'))
);

CREATE TABLE CANTEEN_DISTANCE (
    location_id    INTEGER REFERENCES CAMPUS_LOCATION(location_id),
    canteen_id     INTEGER REFERENCES CAMPUS_LOCATION(location_id),
    distance_m     INTEGER NOT NULL CHECK (distance_m > 0),
    PRIMARY KEY (location_id, canteen_id)
);

CREATE TABLE SEARCH_LOG (
    log_id         INTEGER PRIMARY KEY,
    search_text    VARCHAR(50) NOT NULL,
    facility_id    INTEGER REFERENCES FACILITY(facility_id),
    searched_on    VARCHAR(10) NOT NULL
);

CREATE VIEW VW_FACILITY_DETAILS AS
SELECT f.facility_id, f.facility_name, t.type_name, l.location_name,
       f.floor_no, f.room_no, f.capacity, f.open_time, f.close_time, f.status
FROM   FACILITY f
JOIN   FACILITY_TYPE t   ON f.type_id = t.type_id
JOIN   CAMPUS_LOCATION l ON f.location_id = l.location_id;
