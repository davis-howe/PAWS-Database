USE paws;

-- =====================================================
-- QUERY 1
-- List every application with applicant full name and pet name
-- Demonstrates: JOIN, CONCAT, ORDER BY
-- =====================================================
SELECT
    a.application_id,
    CONCAT(u.first_name, ' ', u.last_name) AS applicant_name,
    p.name AS pet_name,
    p.species,
    a.application_status,
    a.application_date
FROM adoption_application a
JOIN user u
    ON a.user_id = u.user_id
JOIN pet p
    ON a.pet_id = p.pet_id
ORDER BY a.application_date, applicant_name;

-- =====================================================
-- QUERY 2
-- Count how many applications each pet has received
-- Demonstrates: JOIN, COUNT, GROUP BY, ORDER BY
-- =====================================================
SELECT
    p.pet_id,
    p.name AS pet_name,
    p.species,
    COUNT(a.application_id) AS total_applications
FROM pet p
LEFT JOIN adoption_application a
    ON p.pet_id = a.pet_id
GROUP BY p.pet_id, p.name, p.species
ORDER BY total_applications DESC, p.name;

-- =====================================================
-- QUERY 3
-- Show distinct cities where users live
-- Demonstrates: DISTINCT, ORDER BY
-- =====================================================
SELECT DISTINCT
    city,
    state
FROM user_address
ORDER BY state, city;

-- =====================================================
-- QUERY 4
-- Average pet age by species
-- Demonstrates: AVG, GROUP BY, ORDER BY
-- =====================================================
SELECT
    species,
    ROUND(AVG(age), 2) AS average_age
FROM pet
GROUP BY species
ORDER BY average_age DESC;

-- =====================================================
-- QUERY 5
-- Show staff members and how many applications they reviewed
-- Demonstrates: JOIN, COUNT, GROUP BY, CONCAT, ORDER BY
-- =====================================================
SELECT
    s.staff_id,
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    s.role,
    COUNT(a.application_id) AS applications_reviewed
FROM staff s
LEFT JOIN adoption_application a
    ON s.staff_id = a.reviewed_by_staff_id
GROUP BY s.staff_id, s.first_name, s.last_name, s.role
ORDER BY applications_reviewed DESC, staff_name;

-- =====================================================
-- QUERY 6
-- List pets that have not been adopted yet
-- Demonstrates: LEFT JOIN, filtering, ORDER BY
-- =====================================================
SELECT
    p.pet_id,
    p.name,
    p.species,
    p.breed,
    p.intake_date
FROM pet p
LEFT JOIN adoption_record ar
    ON p.pet_id = ar.pet_id
WHERE ar.pet_id IS NULL
ORDER BY p.intake_date;

-- =====================================================
-- QUERY 7
-- Find users who submitted more than one application
-- Demonstrates: SUBQUERY, CONCAT, ORDER BY
-- =====================================================
SELECT
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS applicant_name,
    u.email
FROM user u
WHERE u.user_id IN (
    SELECT user_id
    FROM adoption_application
    GROUP BY user_id
    HAVING COUNT(*) > 1
)
ORDER BY applicant_name;

-- =====================================================
-- QUERY 8
-- Show all completed adoptions with adopter, pet, and staff
-- Demonstrates: multiple JOINs, CONCAT, ORDER BY
-- =====================================================
SELECT
    ar.adoption_record_id,
    CONCAT(u.first_name, ' ', u.last_name) AS adopter_name,
    p.name AS pet_name,
    CONCAT(s.first_name, ' ', s.last_name) AS approved_by,
    ar.approval_date,
    ar.adoption_date,
    ar.final_decision
FROM adoption_record ar
JOIN user u
    ON ar.user_id = u.user_id
JOIN pet p
    ON ar.pet_id = p.pet_id
JOIN staff s
    ON ar.staff_id = s.staff_id
ORDER BY ar.adoption_date DESC;

-- =====================================================
-- QUERY 9
-- Count how many applications exist in each status
-- Demonstrates: aggregate summary, GROUP BY, ORDER BY
-- =====================================================
SELECT
    application_status,
    COUNT(*) AS status_count
FROM adoption_application
GROUP BY application_status
ORDER BY status_count DESC, application_status;

-- =====================================================
-- QUERY 10
-- Find the youngest and oldest pet in the shelter
-- Demonstrates: SUBQUERY, ORDER BY
-- =====================================================
SELECT
    pet_id,
    name,
    species,
    breed,
    age
FROM pet
WHERE age = (SELECT MIN(age) FROM pet)
   OR age = (SELECT MAX(age) FROM pet)
ORDER BY age, name;

-- =====================================================
-- QUERY 11
-- Show each user with their full address in one field
-- Demonstrates: JOIN, CONCAT, ORDER BY
-- =====================================================
SELECT
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name,
    CONCAT(ua.street, ', ', ua.city, ', ', ua.state, ' ', ua.zip_code) AS full_address,
    ua.address_type
FROM user u
JOIN user_address ua
    ON u.user_id = ua.user_id
ORDER BY full_name;

-- =====================================================
-- QUERY 12
-- Find pets that received more applications than the average number of applications per pet
-- Demonstrates: JOIN, COUNT, GROUP BY, SUBQUERY, ORDER BY
-- =====================================================
SELECT
    p.pet_id,
    p.name AS pet_name,
    COUNT(a.application_id) AS application_count
FROM pet p
JOIN adoption_application a
    ON p.pet_id = a.pet_id
GROUP BY p.pet_id, p.name
HAVING COUNT(a.application_id) > (
    SELECT AVG(pet_application_count)
    FROM (
        SELECT COUNT(*) AS pet_application_count
        FROM adoption_application
        GROUP BY pet_id
    ) AS app_counts
)
ORDER BY application_count DESC, pet_name;