-- Constraint checks, 1-8 break a business rule and give an ERROR, 9 succeeds and is rolled back.

-- 1. Hospitality staff members cannot supervise maintenance.
INSERT INTO Maintenance (ship_imo, port_code, employee_id, start_date, end_date)
    VALUES ('9301456', 'ITNAP', 'HS101', '2026-01-02', '2026-03-04');

-- 2. Even if the role is declared, due to the employee_role check.
INSERT INTO Maintenance (ship_imo, port_code, employee_id, employee_role, start_date, end_date)
    VALUES ('9301456', 'ITNAP', 'HS101', 'hospitality_staff', '2026-01-02', '2026-03-04');

-- 3. Officers cannot have hospitality attributes (as IS-A is disjoint).
INSERT INTO Crew_members (employee_id, name, surname, date_of_birth, hiring_date, employee_role,
        officer_rank, license_number, department, main_language)
    VALUES ('OF999', 'Test', 'Officer', '1990-01-01', '2020-12-12', 'officer',
        'Third Officer', 'IT-MAR-00001', 'entertainment', 'Italian');

-- 4. Bookings with insurers must have a policy number.
INSERT INTO Books (passenger_passport_number, cruise_code, booking_date, price, insurer_vat, policy_number)
    VALUES ('YE1128465', 'MLT27', '2026-11-30', 1100.00, 'DE987654321', NULL);

-- 5. Passengers can't book the same cruise twice.
INSERT INTO Books (passenger_passport_number, cruise_code, booking_date, price)
    VALUES ('YB4821930', 'GRK26A', '2026-06-01', 1500.00);

-- 6. Ships cannot leave the port before arriving.
INSERT INTO Stops_at (cruise_code, port_code, arrival_date, arrival_time, departure_date, departure_time)
    VALUES ('MLT27', 'ITCIV', '2027-07-06', '19:00', '2027-07-06', '09:00');

-- 7. Cruises can't return before departing.
INSERT INTO Cruises (code, name, departure_date, return_date, ship_imo)
    VALUES ('TST01', 'Test Cruise', '2027-09-10', '2027-09-03', '9874031');

-- 8. Ships that operated cruises (or have a maintenance record) cannot be deleted.
DELETE FROM Ships WHERE imo = '9301456';

-- 9. Deleting a ship with no cruises successfully deletes its cabins.
BEGIN;
SELECT COUNT(*) AS cabins_before FROM Cabins WHERE ship_imo = '9874031'; -- 2
DELETE FROM Ships WHERE imo = '9874031';
SELECT COUNT(*) AS cabins_after FROM Cabins WHERE ship_imo = '9874031'; -- 0
ROLLBACK;