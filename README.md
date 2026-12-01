# cruise-line-db
Conceptual and relational design of a database for a Mediterranean cruise company. Includes an E/R diagram, a PostgreSQL schema with sample data, and tests for the business rules.

Originally a project for a Data and Knowledge Bases course, later adapted for release.

<img alt="E/R Diagram" src="diagram.png" width=400/>

## Requests
The company's fleet data was scattered across spreadsheets and paper logbooks. The database had to model:

| Element | Requirements |
| --- | --- |
| Ships | Identified by IMO number; name, year built and gross tonnage. |
| Cabins | Every ship has at least one, and a cabin number is unique only within its ship. Stores deck and maximum occupants. Cabins are discarded if a ship is removed. |
| Cruises | Identified by code; name, departure and return dates. Each cruise is operated by exactly one ship; a ship may operate many cruises or none at all. |
| Ports | Identified by international port code; name and country. Each cruise stops at one or more ports, while a port may host many cruises or none at all. For each stop, arrival and departure date and time are stored. Cruises don't stop at the same port more than once. |
| Passengers | Identified by passport number; name, surname, date of birth and nationality. |
| Bookings | Passengers book cruises, and the booking date and price paid are stored. A passenger can book a given cruise only once, and they may not have booked any cruise. A cruise may not have any bookings yet. |
| Insurance | Bookings may be insured by at most one partner company (VAT, name, phone) with a policy number. |
| Crew members | Identified by employee ID; name, surname, date of birth and hiring date. Every crew member is either an officer (rank, license number) or a hospitality staff member (department, main language). |
| Maintenance | Records which officer supervised which ship's maintenance at which port, with start and end dates. Only the latest occurrence per ship, officer and port is kept. |

## Files

| File | Contents |
| --- | --- |
| diagram.png | E/R diagram |
| schema.sql | Tables, keys and constraints (DDL) |
| seed.sql | Synthetic sample data with edge cases |
| constraint_checks.sql | Statements that break business rules, and a successful cascade deletion |

## How to run
Requires PostgreSQL.
```bash
createdb cruise_line
psql -d cruise_line -f schema.sql -f seed.sql
psql -d cruise_line -f constraint_checks.sql # Checks 1-8 fail, check 9 succeeds and is rolled back
```

## Design decisions
- **Officer-only maintenance**: Maintenance stores an employee_role fixed to 'officer' and references (employee_id, employee_role), which Crew_members declares UNIQUE.
- **ISA hierarchy as enum**: Officers and hospitality staff are disjoint, represented with an enum type and checked so each role only has its own attributes filled in.
- **Weak entity**: Cabins are keyed by (number, ship_imo) and cascade on ship deletion.
- **Aggregation**: Bookings are insured, not passengers, so the insurer and policy number are optional columns in Books.
- **Keys from requirements**: Stops_at is keyed by (cruise, port) because cruises visit a port only once. Maintenance is keyed by (ship, port, officer) because only the latest occurrence is kept.

## Example queries
```sql
-- 1. Itinerary of each cruise, ordering ports by arrival
SELECT c.code, c.name, STRING_AGG(p.name, ' -> ' ORDER BY s.arrival_date, s.arrival_time) AS itinerary
    FROM Cruises c
    JOIN Stops_at s ON s.cruise_code = c.code
    JOIN Ports p ON p.port_code = s.port_code
    GROUP BY c.code, c.name, c.departure_date
    ORDER BY c.departure_date;

--   code  |             name             |                          itinerary
-- --------+------------------------------+--------------------------------------------------------------
--  GRK26A | Greek Islands Autumn         | Civitavecchia -> Naples -> Santorini -> Mykonos -> Piraeus
--  WMED27 | Western Mediterranean Spring | Genoa -> Marseille -> Barcelona -> Valletta -> Civitavecchia
--  ...

-- 2. Bookings and revenue per cruise
SELECT c.code, c.name,
        COUNT(b.cruise_code) AS bookings, -- Count(*) would include NULLs
        COALESCE(SUM(b.price), 0) AS revenue
    FROM Cruises c
    LEFT JOIN Books b ON b.cruise_code = c.code
    GROUP BY c.code, c.name, c.departure_date -- Needed for ORDER BY
    ORDER BY c.departure_date;

--   code  |             name             | bookings | revenue
-- --------+------------------------------+----------+---------
--  GRK26A | Greek Islands Autumn         |        5 | 8020.00
--  WMED27 | Western Mediterranean Spring |        4 | 5195.00
--  ...
--  MLT27  | Malta and Sicily Escape      |        0 |       0
```

## Known limitations
- Plain DDL cannot represent "every ship has at least one cabin" or "every cruise at least one stop."
- Stops may fall outside cruises' departure and return dates.
- Arrival and departure times are stored as separate DATE and TIME columns to mirror the E/R diagram's attributes, but TIMESTAMP would simplify the arrival/departure ordering check.