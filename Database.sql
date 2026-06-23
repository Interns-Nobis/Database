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
        ON DELETE CASCADE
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
        ON DELETE CASCADE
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
            aadhaar_no ~ '^[0-9]{12}$'
        ), 
    driving_license VARCHAR(16)
        UNIQUE
        CHECK(
            driving_license ~ '^[A-Z]{2}[0-9]{2}[0-9]{4}[0-9]{7}'
        ),
    passport VARCHAR(8)
        UNIQUE
        CHECK(
            passport ~ '^[A-Z][0-9]{7}$'
        ),
    expiry_date DATE
        CHECK(
            expiry_date > CURRENT_DATE
        ),
    place_of_issue VARCHAR(60),
    citizenship VARCHAR(50),
    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
        ON DELETE CASCADE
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
            photo_attach IN ('Y', 'N')
        ),

    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
        ON DELETE CASCADE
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
        ON DELETE CASCADE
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
        REFERENCES personal_details(emp_id)
        ON DELETE CASCADE,

    FOREIGN KEY (status_code)
        REFERENCES attendance_status(status_code)
        ON DELETE CASCADE
);

CREATE TABLE notifications(
    notif_id SERIAL PRIMARY KEY,
    concerned_employee_id INTEGER NOT NULL,
    recipient_type VARCHAR(10) NOT NULL
        CHECK (recipient_type IN ('ADMIN', 'EMPLOYEE', 'CANDIDATE')),
    notif_type VARCHAR(20) NOT NULL
        CHECK (
            notif_type IN (
                'LEAVE_REQUEST', --done
                'LEAVE_APPROVED', --done
                'LEAVE_REJECTED', --done
                'NEW_CANDIDATE',
                'OFFER_ACCEPTED',
                'CANDIDATE_REJECTED', --done
                'MOVED_TO_REVIEW', --done
                'HR_APPROVED', --done
                'HOD_APPROVED', --done
                'OFFER_RECEIVED' --done
            )
        ),
    title VARCHAR(50) NOT NULL,
    notif_content VARCHAR(100) NOT NULL,
    notif_status VARCHAR(15) NOT NULL DEFAULT 'Unread',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (concerned_employee_id)
        REFERENCES personal_details(emp_id)
        ON DELETE CASCADE
);

-- INSERT INTO notifications
-- (   
--     concerned_employee_id,
--     recipient_type,
--     notif_type,
--     title,
--     notif_content
-- )
-- VALUES
-- (
--     1,
--     'ADMIN',
--     'LEAVE_REQUEST',
--     'New Leave Request',
--     'Amit Kumar has requested leave from 10-Jul-2025 to 12-Jul-2025.'
-- );


-- USERS

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,

    emp_id INTEGER UNIQUE NOT NULL,

    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,

    hashed_password VARCHAR(255) NOT NULL,

    is_admin BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (emp_id)
        REFERENCES personal_details(emp_id)
        ON DELETE CASCADE
);



-- PERMISSIONS

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,

    permission_name VARCHAR(100) UNIQUE NOT NULL
);



-- USER PERMISSIONS

CREATE TABLE user_permissions (
    id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL,
    permission_id INTEGER NOT NULL,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (permission_id)
        REFERENCES permissions(permission_id)
        ON DELETE CASCADE,

    UNIQUE(user_id, permission_id)
);


INSERT INTO permissions (permission_name)
VALUES
('Dashboard'),
('Attendance'),
('Leave Management'),
('Candidate Management'),
('Employee Management');

-- for queries 
--SELECT
--     emp_id,
--     COUNT(*) FILTER (WHERE status_code='P') AS present,
--     COUNT(*) FILTER (WHERE status_code='WFH') AS wfh,
--     COUNT(*) FILTER (WHERE status_code='PL') AS pl
-- FROM attendance_records
-- GROUP BY emp_id;


-- ALTER TABLE leave_requests
-- ADD emp_id INTEGER

INSERT INTO personal_details
VALUES (
    '2' , 'Mr', 'Amit', 'Sumit', 'Kumar', '01-01-2007', '+123456789', 'Hindi');

INSERT INTO personal_details
VALUES (
    '1' , 'Mr', 'Rahul', 'Sumit', 'Sharma', '01-01-2007', '+123456789', 'Hindi');

SELECT * FROM personal_details;

--to drop all the tables 

-- DROP TABLE present_address;
-- DROP TABLE permanent_address;
-- DROP TABLE banking_details;
-- DROP TABLE misc;
-- DROP TABLE employee_languages;
-- DROP TABLE attendance_records;
-- DROP TABLE attendance_status;
-- DROP TABLE notifications;
-- DROP TABLE personal_details;