-- =====================================================================
-- Sample data for the cruise-line database.
-- All names, codes and companies are fictional.
-- =====================================================================

-- Ships
INSERT INTO Ships (imo, name, year_built, gross_tonnage) VALUES
    ('9301456', 'Aurora del Mare',  2009,  92000),
    ('9412783', 'Stella Ionica',    2014,  68500),
    ('9587120', 'Vento di Levante', 2019, 115000),
    ('9874031', 'Perla Tirrenica',  2026,  54000);   -- newly acquired, no cruises yet

-- Cabins
INSERT INTO Cabins (number, ship_imo, deck, max_occupants) VALUES
    (7012,  '9301456', 'Deck 7',  2),
    (7014,  '9301456', 'Deck 7',  2),
    (8020,  '9301456', 'Deck 8',  4),
    (8022,  '9301456', 'Deck 8',  3),
    (9001,  '9301456', 'Deck 9',  2),
    (7012,  '9412783', 'Deck 7',  2),   -- Cabin 7012 exists on three ships: cabins are identified only within their ship.
    (5003,  '9412783', 'Deck 5',  2),
    (5005,  '9412783', 'Deck 5',  3),
    (7012,  '9587120', 'Deck 7',  2),
    (10010, '9587120', 'Deck 10', 4),
    (10012, '9587120', 'Deck 10', 4),
    (11001, '9587120', 'Deck 11', 2),
    (3001,  '9874031', 'Deck 3',  2),
    (3002,  '9874031', 'Deck 3',  2);

-- Ports
INSERT INTO Ports (port_code, name, country) VALUES
    ('ITGOA', 'Genoa',        'Italy'),
    ('ITNAP', 'Naples',       'Italy'),
    ('ITCIV', 'Civitavecchia','Italy'),
    ('ITVCE', 'Venice',       'Italy'),
    ('ITPMO', 'Palermo',      'Italy'),
    ('ITTRS', 'Trieste',      'Italy'),     -- under consideration, no stops yet
    ('GRPIR', 'Piraeus',      'Greece'),
    ('GRJMK', 'Mykonos',      'Greece'),
    ('GRJTR', 'Santorini',    'Greece'),
    ('HRDBV', 'Dubrovnik',    'Croatia'),
    ('ESBCN', 'Barcelona',    'Spain'),
    ('FRMRS', 'Marseille',    'France'),
    ('MTMLA', 'Valletta',     'Malta');

-- Cruises
INSERT INTO Cruises (code, name, departure_date, return_date, ship_imo) VALUES
    ('GRK26A', 'Greek Islands Autumn',         '2026-10-03', '2026-10-10', '9301456'),
    ('WMED27', 'Western Mediterranean Spring', '2027-04-10', '2027-04-17', '9587120'),
    ('ADR27',  'Adriatic Gems',                '2027-05-08', '2027-05-14', '9412783'),
    ('GRK27S', 'Greek Islands Summer',         '2027-06-12', '2027-06-19', '9301456'),
    ('MLT27',  'Malta and Sicily Escape',      '2027-07-03', '2027-07-08', '9412783');  -- no bookings yet

-- Stops At
INSERT INTO Stops_at (cruise_code, port_code, arrival_date, arrival_time, departure_date, departure_time) VALUES
    ('GRK26A', 'ITCIV', '2026-10-03', '08:00', '2026-10-03', '18:00'),
    ('GRK26A', 'ITNAP', '2026-10-04', '07:30', '2026-10-04', '17:00'),
    ('GRK26A', 'GRJTR', '2026-10-06', '08:00', '2026-10-06', '20:00'),
    ('GRK26A', 'GRJMK', '2026-10-07', '09:00', '2026-10-08', '01:00'),   -- overnight stop
    ('GRK26A', 'GRPIR', '2026-10-09', '07:00', '2026-10-10', '10:00'),
    ('WMED27', 'ITGOA', '2027-04-10', '09:00', '2027-04-10', '17:00'),
    ('WMED27', 'FRMRS', '2027-04-11', '08:00', '2027-04-11', '18:00'),
    ('WMED27', 'ESBCN', '2027-04-12', '08:00', '2027-04-13', '13:00'),
    ('WMED27', 'MTMLA', '2027-04-15', '09:00', '2027-04-15', '19:00'),
    ('WMED27', 'ITCIV', '2027-04-17', '07:00', '2027-04-17', '10:00'),
    ('ADR27',  'ITVCE', '2027-05-08', '10:00', '2027-05-08', '18:00'),
    ('ADR27',  'HRDBV', '2027-05-10', '08:00', '2027-05-10', '18:00'),
    ('ADR27',  'GRPIR', '2027-05-13', '07:00', '2027-05-14', '09:00'),
    ('GRK27S', 'GRPIR', '2027-06-12', '12:00', '2027-06-12', '18:00'),
    ('GRK27S', 'GRJMK', '2027-06-13', '09:00', '2027-06-13', '23:00'),
    ('GRK27S', 'GRJTR', '2027-06-14', '08:00', '2027-06-14', '20:00'),
    ('GRK27S', 'ITNAP', '2027-06-17', '08:00', '2027-06-17', '18:00'),
    ('GRK27S', 'ITCIV', '2027-06-19', '06:00', '2027-06-19', '09:00'),
    ('MLT27',  'ITPMO', '2027-07-03', '09:00', '2027-07-03', '18:00'),
    ('MLT27',  'MTMLA', '2027-07-05', '08:00', '2027-07-05', '19:00'),
    ('MLT27',  'ITNAP', '2027-07-08', '07:00', '2027-07-08', '09:00');

-- Passengers
INSERT INTO Passengers (passport_number, name, surname, date_of_birth, nationality) VALUES
    ('YB4821930', 'Giulia', 'Romano',    '1991-03-14', 'Italian'),
    ('YC7310284', 'Marco',  'Ferri',     '1985-11-02', 'Italian'),
    ('C01X7TR42', 'Lena',   'Hoffmann',  '1979-06-21', 'German'),
    ('21AB45678', 'Claire', 'Dubois',    '1996-01-30', 'French'),
    ('PAA123456', 'Javier', 'Ortega',    '1988-09-09', 'Spanish'),
    ('AE0473921', 'Eleni',  'Papadaki',  '1993-12-05', 'Greek'),
    ('541203987', 'Thomas', 'Clarke',    '1970-04-18', 'British'),
    ('YD9034571', 'Sofia',  'Galli',     '2001-07-27', 'Italian'),
    ('LK7720391', 'Anna',   'Kowalska',  '1983-02-11', 'Polish'),
    ('YE1128465', 'Luca',   'Moretti',   '1999-05-03', 'Italian');   -- newsletter only, no bookings

-- Insurance Companies
INSERT INTO Insurance_companies (vat, name, phone) VALUES
    ('IT09876543210', 'Onda Sicura Assicurazioni', '+39 02 5550 1234'),
    ('FR12345678901', 'Égée Assurances Voyage',    '+33 4 5550 1234'),
    ('DE987654321',   'Nordstern Reiseschutz',     '+49 30 5550 9876');   -- partner with no policies yet

-- Bookings
INSERT INTO Books (passenger_passport_number, cruise_code, booking_date, price, insurer_vat, policy_number) VALUES
    ('YB4821930', 'GRK26A', '2026-05-12', 1480.00, 'IT09876543210', 'OS-26-00412'),
    ('YC7310284', 'GRK26A', '2026-05-12', 1480.00, 'IT09876543210', 'OS-26-00413'),
    ('C01X7TR42', 'GRK26A', '2026-07-01', 1720.00, NULL,            NULL),
    ('541203987', 'GRK26A', '2026-08-20', 1950.00, 'FR12345678901', 'EG-7781203'),
    ('AE0473921', 'GRK26A', '2026-09-15', 1390.00, NULL,            NULL),
    ('21AB45678', 'WMED27', '2026-11-03', 1310.00, 'FR12345678901', 'EG-7790014'),
    ('PAA123456', 'WMED27', '2026-11-20', 1250.00, NULL,            NULL),
    ('YB4821930', 'WMED27', '2026-11-25', 1340.00, 'IT09876543210', 'OS-26-01977'),
    ('LK7720391', 'WMED27', '2026-11-28', 1295.00, NULL,            NULL),
    ('541203987', 'ADR27',  '2026-10-30', 1120.00, NULL,            NULL),
    ('YD9034571', 'ADR27',  '2026-11-18',  990.00, 'IT09876543210', 'OS-26-01850'),
    ('AE0473921', 'GRK27S', '2026-11-10', 1650.00, 'FR12345678901', 'EG-7790551'),
    ('C01X7TR42', 'GRK27S', '2026-11-22', 1890.00, NULL,            NULL),
    ('YC7310284', 'GRK27S', '2026-11-26', 1700.00, NULL,            NULL);

-- Crew Members
INSERT INTO Crew_members (employee_id, name, surname, date_of_birth, hiring_date, employee_role,
                          officer_rank, license_number, department, main_language) VALUES
    ('OF001', 'Andrea', 'Esposito', '1975-02-19', '2004-06-01', 'officer', 'Captain',        'IT-MAR-118204', NULL, NULL),
    ('OF002', 'Nikos',  'Georgiou', '1982-08-08', '2010-03-15', 'officer', 'Chief Engineer', 'GR-NAV-55130',  NULL, NULL),
    ('OF003', 'Chiara', 'Bassi',    '1988-10-23', '2015-09-01', 'officer', 'Second Officer', 'IT-MAR-204771', NULL, NULL),
    ('OF004', 'Pierre', 'Laurent',  '1979-05-30', '2012-01-10', 'officer', 'Staff Captain',  'FR-MAR-88412',  NULL, NULL),
    ('HS101', 'Marta',  'Rinaldi',  '1994-04-04', '2019-04-01', 'hospitality_staff', NULL, NULL, 'restaurant',     'Italian'),
    ('HS102', 'Diego',  'Navarro',  '1990-12-12', '2017-05-20', 'hospitality_staff', NULL, NULL, 'entertainment',  'Spanish'),
    ('HS103', 'Ewa',    'Nowak',    '1997-03-08', '2021-02-01', 'hospitality_staff', NULL, NULL, 'housekeeping',   'Polish'),
    ('HS104', 'Sam',    'Okafor',   '1992-07-15', '2020-06-15', 'hospitality_staff', NULL, NULL, 'guest services', 'English');

-- Maintenance
INSERT INTO Maintenance (ship_imo, port_code, employee_id, start_date, end_date) VALUES
    ('9301456', 'ITGOA', 'OF002', '2026-01-12', '2026-02-20'),
    ('9301456', 'GRPIR', 'OF002', '2025-11-03', '2025-11-25'),
    ('9587120', 'ITGOA', 'OF004', '2026-02-02', '2026-03-10'),
    ('9587120', 'ITGOA', 'OF002', '2024-12-01', '2025-01-15'),   -- same ship and port, different officer
    ('9412783', 'HRDBV', 'OF003', '2026-03-01', '2026-03-18'),
    ('9412783', 'MTMLA', 'OF003', '2025-02-10', '2025-02-28');