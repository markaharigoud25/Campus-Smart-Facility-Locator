# Campus Smart Facility Locator

A Database Management Systems (DBMS) PBL project that helps students, staff, and visitors locate campus facilities, check operating hours and status, compare canteen menus, find the nearest canteen, and analyze search activity.

## Database design

Six normalized (3NF) relational tables: CAMPUS_LOCATION, FACILITY_TYPE, FACILITY, MENU_ITEM, CANTEEN_DISTANCE, SEARCH_LOG. The VW_FACILITY_DETAILS view combines facility, type, and location details. Primary keys, foreign keys, CHECK constraints, defaults, and unique constraints protect data integrity.

## Files
- `schema.sql` — database tables and view (SQLite with foreign key enforcement).
- `data.sql` — sample campus data from the project report.
- `queries.sql` — facility, canteen, timing, and analytics queries; sample insert and update.
- `integrity_tests.sql` — two intentionally invalid insertions that should fail.

## Run
Using the SQLite command-line shell:
```sh
sqlite3 campus_facility.db
```
```sql
.read schema.sql
.read data.sql
.read queries.sql
```
On a freshly initialized database, initial counts should be 9 locations, 10 facility types, 38 facilities, 18 menu items, 14 distance records, and 15 search records. Run `.read integrity_tests.sql` separately to see the expected CHECK and foreign key errors.

## Course mapping
- CO1: entity-relationship modelling.
- CO2: relational constraints and normalization.
- CO3: SQL querying (relational SQL portion).
- PO1, PO2, PO3, PO4, PO5, PO6, PO11
- PSO1, PSO3
- SDG 9, SDG 11

PO and PSO mappings follow the DBMS lab syllabus mapping for CO1–CO3; they do not imply that every associated outcome is independently demonstrated by the project.

Sample data is illustrative, not a live campus directory.
