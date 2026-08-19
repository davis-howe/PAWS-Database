/* STILL NEEDED - UPDATE TRIGGER */


/* INSERTION TRIGGER - prevents the creation of duplicate adoption records
before an insert checks if one already exists for a pet */
DELIMITER $$

CREATE TRIGGER trg_prevent_duplicate_adoption
BEFORE INSERT ON ADOPTION_RECORD -- when creating new adoption record
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM ADOPTION_RECORD
        WHERE pet_id = NEW.pet_id -- checks if pet id of new adoption record is already associated with an adoption record
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This pet has already been adopted.';
    END IF;
END$$

DELIMITER ;


/* DELETEION TRIGGER - prevents deleteion of adoption records */
DELIMITER $$

CREATE TRIGGER trg_before_adoption_delete
BEFORE DELETE ON ADOPTION_RECORD -- prevents the deletion of an adoption record
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Deletion not allowed: Adoption records are permanent.';
END$$

DELIMITER ;

/* PROCEDURE 1 - displays all pets available for adoption */
DELIMITER $$

CREATE PROCEDURE GetAvailablePets()
BEGIN
    SELECT *
    FROM PET
    WHERE pet_id NOT IN (
		-- checks if a pets id is assocaited with an adoption record, if it is not then it is selected
        SELECT pet_id FROM ADOPTION_RECORD 
    );
END$$

DELIMITER ;

/* PROCEDURE 2 - count applications by status, counts number of applications in each status */
DELIMITER $$

CREATE PROCEDURE ApplicationStatusSummary()
BEGIN
    SELECT application_status, COUNT(*) AS total 
    FROM ADOPTION_APPLICATION
    GROUP BY application_status;
    -- finds count of each application status (i.e number of approved, submitted, under review and rejected applications)
END$$

DELIMITER ;

/* FUNCTION 1 - calculate the percentage of pets that have been adopted */
DELIMITER $$

CREATE FUNCTION AdoptionRate()
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE totalPets INT;
    DECLARE adoptedPets INT;

    SELECT COUNT(*) INTO totalPets FROM PET; -- selects total number of pets in database
    SELECT COUNT(DISTINCT pet_id) INTO adoptedPets FROM ADOPTION_RECORD; -- selects number of pets that have been adopted by checking adoption records

    RETURN (adoptedPets / totalPets) * 100; -- calculates percentage of pets that have been adopted
END$$

DELIMITER ;

/* FUNCTION 2 - calculates total number of applications for a specific pet */
DELIMITER $$

CREATE FUNCTION GetApplicationCountForPet(p_pet_id INT) -- passed a pet id
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE app_count INT;

    SELECT COUNT(*) INTO app_count
    FROM ADOPTION_APPLICATION
    WHERE pet_id = p_pet_id; -- selects the count of applications for the specific pet
    RETURN app_count;
END$$

DELIMITER ;

/* FUNCTION 3 - Passed a pet id, calculates the number of days the pet has been in the shelter */
DELIMITER $$

CREATE FUNCTION GetDaysInShelter(p_pet_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE intakeDate DATE;

    -- Get intake date for the given pet
    SELECT intake_date INTO intakeDate
    FROM PET
    WHERE pet_id = p_pet_id;

    -- Return number of days in shelter
    RETURN DATEDIFF(CURDATE(), intakeDate);
END$$

DELIMITER ;
