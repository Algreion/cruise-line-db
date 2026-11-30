
-- Ships (entity set)
CREATE TABLE Ships (
    imo CHAR(7),
    name VARCHAR(50) NOT NULL,
    year_built INTEGER NOT NULL,
    gross_tonnage INTEGER NOT NULL CHECK (gross_tonnage > 0),
    PRIMARY KEY (imo)
);


-- Cabins (weak entity set)
CREATE TABLE Cabins (
    number INTEGER,
    ship_imo CHAR(7),
    deck VARCHAR(50) NOT NULL,
    max_occupants INTEGER NOT NULL CHECK (max_occupants > 0),
    PRIMARY KEY (number, ship_imo),
    FOREIGN KEY (ship_imo) REFERENCES Ships (imo)
        ON DELETE CASCADE
);


-- Cruises (entity set) + Operates
CREATE TABLE Cruises (
    code VARCHAR(10),
    name VARCHAR(50) NOT NULL,
    departure_date DATE NOT NULL,
    return_date DATE NOT NULL,
    ship_imo CHAR(7) NOT NULL,
    PRIMARY KEY (code),
    FOREIGN KEY (ship_imo) REFERENCES Ships (imo),
    CHECK (departure_date <= return_date)
);


-- Ports (entity set)
CREATE TABLE Ports (
    port_code VARCHAR(10),
    name VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    PRIMARY KEY (port_code)
);


-- Stops at (relationship of Cruises and Port)
CREATE TABLE Stops_at (
    cruise_code VARCHAR(10),
    port_code VARCHAR(10),
    arrival_date DATE NOT NULL,
    arrival_time TIME NOT NULL,
    departure_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    PRIMARY KEY (cruise_code, port_code),
    FOREIGN KEY (cruise_code) REFERENCES Cruises (code),
    FOREIGN KEY (port_code) REFERENCES Ports (port_code),
    CHECK (arrival_date < departure_date
            OR (arrival_date = departure_date AND arrival_time <= departure_time))
);


-- Passengers (entity set)
CREATE TABLE Passengers (
    passport_number VARCHAR(20),
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    PRIMARY KEY (passport_number)
);


-- Insurance Companies (entity set)
CREATE TABLE Insurance_companies (
    vat VARCHAR(20),
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (vat)
);


-- Books (relationship of Passengers and Cruises) + Insures aggregation
CREATE TABLE Books (
    passenger_passport_number VARCHAR(20),
    cruise_code VARCHAR(10),
    booking_date DATE NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price>=0),
    insurer_vat VARCHAR(20),
    policy_number VARCHAR(20),
    PRIMARY KEY (passenger_passport_number, cruise_code),
    FOREIGN KEY (passenger_passport_number) REFERENCES Passengers (passport_number),
    FOREIGN KEY (cruise_code) REFERENCES Cruises (code),
    FOREIGN KEY (insurer_vat) REFERENCES Insurance_companies (vat),
    CHECK ((insurer_vat IS NULL) = (policy_number IS NULL))
);


-- Crew Members + ISA Officers & Hospitality staff (entity sets)
CREATE TYPE crew_role AS ENUM('officer','hospitality_staff');
CREATE TABLE Crew_members (
    employee_id VARCHAR(10),
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    hiring_date DATE NOT NULL,
    employee_role crew_role NOT NULL,
    -- Officers
    officer_rank VARCHAR(50),
    license_number VARCHAR(20),
    -- Hospitality Staff
    department VARCHAR(50),
    main_language VARCHAR(50),
    PRIMARY KEY (employee_id),
    CHECK (date_of_birth <= hiring_date),
    UNIQUE (employee_id, employee_role),
    CHECK (
        (employee_role = 'officer' AND officer_rank IS NOT NULL AND license_number IS NOT NULL
            AND department IS NULL AND main_language IS NULL)
        OR
        (employee_role = 'hospitality_staff' AND officer_rank is NULL and license_number IS NULL
            AND department IS NOT NULL and main_language IS NOT NULL)
    )
);


-- Maintenance (ternary relationship of Ships, Ports and Officers)
CREATE TABLE Maintenance (
    ship_imo CHAR(7),
    port_code VARCHAR(10),
    employee_id VARCHAR(10),
    employee_role crew_role NOT NULL DEFAULT 'officer' CHECK (employee_role = 'officer'),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    PRIMARY KEY (ship_imo,port_code,employee_id),
    FOREIGN KEY (ship_imo) REFERENCES Ships (imo),
    FOREIGN KEY (port_code) REFERENCES Ports (port_code),
    FOREIGN KEY (employee_id,employee_role) REFERENCES Crew_members (employee_id,employee_role),
    CHECK (start_date <= end_date)
);