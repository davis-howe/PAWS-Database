DROP DATABASE IF EXISTS paws;
CREATE DATABASE paws;
USE paws;

-- =====================================================
-- PAWS DATABASE SCHEMA
-- =====================================================

CREATE TABLE USER (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE STAFF (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20)
);

CREATE TABLE PET (
    pet_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    species VARCHAR(30) NOT NULL,
    breed VARCHAR(50) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    age INT,
    intake_date DATE NOT NULL,
    medical_notes VARCHAR(255),
    CONSTRAINT chk_pet_age CHECK (age IS NULL OR age >= 0)
);

CREATE TABLE USER_ADDRESS (
    address_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    street VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,
    zip_code VARCHAR(10) NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    CONSTRAINT fk_user_address_user
        FOREIGN KEY (user_id) REFERENCES USER(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE ADOPTION_APPLICATION (
    application_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    pet_id INT NOT NULL,
    reviewed_by_staff_id INT NULL,
    application_date DATE NOT NULL,
    household_details VARCHAR(255) NOT NULL,
    pet_experience VARCHAR(255),
    policy_agreement BOOLEAN NOT NULL DEFAULT TRUE,
    application_status VARCHAR(20) NOT NULL DEFAULT 'Submitted',
    last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_application_user
        FOREIGN KEY (user_id) REFERENCES USER(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_application_pet
        FOREIGN KEY (pet_id) REFERENCES PET(pet_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_application_staff
        FOREIGN KEY (reviewed_by_staff_id) REFERENCES STAFF(staff_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT chk_application_status
        CHECK (application_status IN ('Submitted', 'Under Review', 'Approved', 'Rejected'))
);

CREATE TABLE ADOPTION_RECORD (
    adoption_record_id INT PRIMARY KEY,
    application_id INT NOT NULL UNIQUE,
    user_id INT NOT NULL,
    pet_id INT NOT NULL UNIQUE,
    staff_id INT NOT NULL,
    approval_date DATE NOT NULL,
    adoption_date DATE NOT NULL,
    final_decision VARCHAR(20) NOT NULL,
    notes VARCHAR(255),

    CONSTRAINT fk_record_application
        FOREIGN KEY (application_id) REFERENCES ADOPTION_APPLICATION(application_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_record_user
        FOREIGN KEY (user_id) REFERENCES USER(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_record_pet
        FOREIGN KEY (pet_id) REFERENCES PET(pet_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_record_staff
        FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_final_decision
        CHECK (final_decision IN ('Approved', 'Rejected'))
);
