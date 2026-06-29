CREATE TABLE personal_details(
    emp_id INTEGER PRIMARY KEY,

    salutation VARCHAR(4)
     CHECK ( salutation IN ('Mr', 'Mrs', 'Ms')),
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_Birth DATE 
        CHECK (date_of_birth < CURRENT_DATE),

    mobile_no VARCHAR(15)
        CHECK (mobile_no ~ '^\+[1-9][0-9]{7,14}$'),
    mother_tongue VARCHAR(30)

);


-- ALTER TABLE personal_details
-- ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
-- ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE present_address(
    emp_id INTEGER PRIMARY KEY,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode INTEGER,
    home_tel_no VARCHAR(15),
    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
);


CREATE TABLE permanent_address(
    emp_id INTEGER PRIMARY KEY,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode INTEGER,
    home_tel_no VARCHAR(15),
    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
);


CREATE TABLE banking_details(
    emp_id INTEGER PRIMARY KEY,
    bank_name VARCHAR(100),
    branch VARCHAR(75),
    IFSC VARCHAR(11)
        CHECK (
            IFSC ~ '^[A-Z]{4}0[A-Z0-9]{6}$'
        ),
    cancelled_cheque VARCHAR(1)
        CHECK (
            cancelled_cheque IN ('Y', 'N')
        ),
    pan_no VARCHAR(10)
        UNIQUE
        CHECK (
            pan_no ~ '^[A-Z]{5}[0-9]{4}[A-Z]$'
        ),
    aadhaar_no VARCHAR(12)
        UNIQUE
        CHECK(
            aadhaar_no='[A-Z]{12}'
        ), 
    driving_license VARCHAR(16)
        UNIQUE
        CHECK(
            driving_license ~ '^[A-Z]{2}[0-9]{2}[0-9]{4}[0-9]{7}'
        ),
    passport VARCHAR(8)
        UNIQUE
        CHECK(
            passport ~ '^[A-Z][0-9]7$'
        ),
    expiry_date DATE
        CHECK(
            expiry_date > CURRENT_DATE
        ),
    place_of_issue VARCHAR(60),
    citizenship VARCHAR(50),
    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
);


CREATE TABLE misc(
    emp_id INTEGER PRIMARY KEY,
    applied_workpermit VARCHAR(1)
        CHECK( applied_workpermit IN ('Yes', 'No')),

    rejected_workpermit VARCHAR(1)
        CHECK(rejected_workpermit IN ('Yes', 'No')),

    country VARCHAR(25),

    CHECK(
        (applied_workpermit = 'Yes' AND country IS NOT NULL)
        
        OR

        (rejected_workpermit = 'Yes' AND country IS NOT NULL)

    ),

    photo_attach VARCHAR(1)
        CHECK(
            photo_attach IN ('Yes', 'No')
        ),

    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
);



CREATE TABLE employee_languages (
    language_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    language_name VARCHAR(30) NOT NULL,

    can_write CHAR(1)
        CHECK (can_write IN ('Y', 'N')),

    can_speak CHAR(1)
        CHECK (can_speak IN ('Y', 'N')),

    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
);


-- attendance tables starts from here 

CREATE TABLE attendance_status(
    
    status_code VARCHAR(5) PRIMARY KEY,
    description VARCHAR(100)
);

INSERT INTO attendance_status VALUES
('P', 'Present'),
('WFH', 'Work From Home'),
('OS', 'On Site'),
('PL', 'Privilege Leave'),
('SL', 'Sick Leave'),
('HD', 'Half Day'),
('H', 'Holiday');

CREATE TABLE attendance_records(
    attendance_id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    attendance_date DATE NOT NULL,
    status_code VARCHAR(5) NOT NULL,

    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id),

    FOREIGN KEY (status_code)
        REFERENCES attendance_status(status_code)
)

--Candiates
CREATE TABLE candidates (
    candidate_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mobile VARCHAR(20),
    dob DATE,
    department VARCHAR(100),
    designation VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Created',
    remarks TEXT
);



-- for queries 
--SELECT
--     emp_id,
--     COUNT(*) FILTER (WHERE status_code='P') AS present,
--     COUNT(*) FILTER (WHERE status_code='WFH') AS wfh,
--     COUNT(*) FILTER (WHERE status_code='PL') AS pl
-- FROM attendance_records
-- GROUP BY emp_id;

--to drop all the tables 

-- ALTER TABLE leave_requests
-- ADD emp_id INTEGER

INSERT INTO personal_details
VALUES (
    '2' , 'Mr', 'Amit', 'Sumit', 'Kumar', '01-01-2007', '+123456789', 'Hindi');

SELECT * FROM personal_details;

