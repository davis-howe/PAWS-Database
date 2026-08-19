USE paws;

SET FOREIGN_KEY_CHECKS = 0;


-- ===================== USERS =====================
INSERT INTO user (user_id, first_name, last_name, email, password_hash, phone_number) VALUES
(1, 'Emma', 'Carter', 'emma.carter@example.com', 'hash_emma_carter', '312-555-0101'),
(2, 'Noah', 'Bennett', 'noah.bennett@example.com', 'hash_noah_bennett', '312-555-0102'),
(3, 'Olivia', 'Reed', 'olivia.reed@example.com', 'hash_olivia_reed', '312-555-0103'),
(4, 'Liam', 'Foster', 'liam.foster@example.com', 'hash_liam_foster', '312-555-0104'),
(5, 'Ava', 'Mitchell', 'ava.mitchell@example.com', 'hash_ava_mitchell', '312-555-0105'),
(6, 'Ethan', 'Parker', 'ethan.parker@example.com', 'hash_ethan_parker', '312-555-0106'),
(7, 'Sophia', 'Bailey', 'sophia.bailey@example.com', 'hash_sophia_bailey', '312-555-0107'),
(8, 'Mason', 'Collins', 'mason.collins@example.com', 'hash_mason_collins', '312-555-0108'),
(9, 'Isabella', 'Turner', 'isabella.turner@example.com', 'hash_isabella_turner', '312-555-0109'),
(10, 'Logan', 'Murphy', 'logan.murphy@example.com', 'hash_logan_murphy', '312-555-0110'),
(11, 'Mia', 'Cook', 'mia.cook@example.com', 'hash_mia_cook', '312-555-0111'),
(12, 'James', 'Rivera', 'james.rivera@example.com', 'hash_james_rivera', '312-555-0112'),
(13, 'Charlotte', 'Morgan', 'charlotte.morgan@example.com', 'hash_charlotte_morgan', '312-555-0113'),
(14, 'Benjamin', 'Brooks', 'benjamin.brooks@example.com', 'hash_benjamin_brooks', '312-555-0114'),
(15, 'Amelia', 'Kelly', 'amelia.kelly@example.com', 'hash_amelia_kelly', '312-555-0115'),
(16, 'Lucas', 'Powell', 'lucas.powell@example.com', 'hash_lucas_powell', '312-555-0116'),
(17, 'Harper', 'Long', 'harper.long@example.com', 'hash_harper_long', '312-555-0117'),
(18, 'Henry', 'Ward', 'henry.ward@example.com', 'hash_henry_ward', '312-555-0118'),
(19, 'Evelyn', 'Price', 'evelyn.price@example.com', 'hash_evelyn_price', '312-555-0119'),
(20, 'Alexander', 'Gray', 'alex.gray@example.com', 'hash_alex_gray', '312-555-0120'),
(21, 'Abigail', 'Sanders', 'abigail.sanders@example.com', 'hash_abigail_sanders', '312-555-0121'),
(22, 'Michael', 'Hughes', 'michael.hughes@example.com', 'hash_michael_hughes', '312-555-0122'),
(23, 'Ella', 'Bryant', 'ella.bryant@example.com', 'hash_ella_bryant', '312-555-0123'),
(24, 'Daniel', 'Russell', 'daniel.russell@example.com', 'hash_daniel_russell', '312-555-0124');

-- ===================== USER ADDRESSES =====================
INSERT INTO user_address (address_id, user_id, street, city, state, zip_code, address_type) VALUES
(1, 1, '101 Maple St', 'Chicago', 'IL', '60607', 'Home'),
(2, 2, '245 Pine Ave', 'Naperville', 'IL', '60540', 'Home'),
(3, 3, '78 Lake Shore Dr', 'Evanston', 'IL', '60201', 'Home'),
(4, 4, '890 Oak Ln', 'Aurora', 'IL', '60505', 'Home'),
(5, 5, '56 Cedar Ct', 'Joliet', 'IL', '60431', 'Home'),
(6, 6, '320 Birch Rd', 'Elgin', 'IL', '60120', 'Home'),
(7, 7, '44 Willow Way', 'Schaumburg', 'IL', '60173', 'Home'),
(8, 8, '16 Sunset Blvd', 'Oak Park', 'IL', '60302', 'Home'),
(9, 9, '922 Meadow Dr', 'Wheaton', 'IL', '60187', 'Home'),
(10, 10, '73 Walnut St', 'Skokie', 'IL', '60076', 'Home'),
(11, 11, '611 Prairie Ave', 'Arlington Heights', 'IL', '60005', 'Home'),
(12, 12, '204 Lincoln St', 'Tinley Park', 'IL', '60477', 'Home'),
(13, 13, '777 Ivy Rd', 'Bolingbrook', 'IL', '60440', 'Home'),
(14, 14, '900 Forest Ave', 'Downers Grove', 'IL', '60515', 'Home'),
(15, 15, '128 Ridge St', 'Des Plaines', 'IL', '60016', 'Home'),
(16, 16, '511 Parkview Dr', 'Palatine', 'IL', '60067', 'Home'),
(17, 17, '88 River Rd', 'Glenview', 'IL', '60025', 'Home'),
(18, 18, '64 Cherry St', 'Plainfield', 'IL', '60544', 'Home'),
(19, 19, '340 Adams Ave', 'Romeoville', 'IL', '60446', 'Home'),
(20, 20, '72 Harbor Ln', 'Buffalo Grove', 'IL', '60089', 'Home'),
(21, 21, '18 Garden Ct', 'Lombard', 'IL', '60148', 'Home'),
(22, 22, '540 Brookside Dr', 'Crystal Lake', 'IL', '60014', 'Home'),
(23, 23, '39 Hilltop Rd', 'Bartlett', 'IL', '60103', 'Home'),
(24, 24, '708 Monroe Ave', 'Orland Park', 'IL', '60462', 'Home');

-- ===================== STAFF =====================
INSERT INTO staff (staff_id, first_name, last_name, email, password_hash, phone_number, role) VALUES
(1, 'Diego', 'Macias', 'diego.macias@pawshomes.org', 'hash_staff_diego', '773-555-0201', 'Coordinator'),
(2, 'Albert', 'Kunjumon', 'albert.kunjumon@pawshomes.org', 'hash_staff_albert', '773-555-0202', 'Manager'),
(3, 'Davis', 'Howe', 'davis.howe@pawshomes.org', 'hash_staff_davis', '773-555-0203', 'Adoption Counselor'),
(4, 'Samuel', 'Arnatt', 'samuel.arnatt@pawshomes.org', 'hash_staff_samuel', '773-555-0204', 'Veterinary Liaison'),
(5, 'Rachel', 'Nguyen', 'rachel.nguyen@pawshomes.org', 'hash_staff_rachel', '773-555-0205', 'Adoption Counselor'),
(6, 'Marcus', 'Lee', 'marcus.lee@pawshomes.org', 'hash_staff_marcus', '773-555-0206', 'Shelter Admin');

-- ===================== PETS =====================
INSERT INTO pet (pet_id, name, species, breed, gender, age, intake_date, medical_notes) VALUES
(1, 'Bella', 'Dog', 'Labrador Mix', 'Female', 3, '2026-01-05', 'Healthy and energetic. Knows sit and stay.'),
(2, 'Milo', 'Cat', 'Tabby', 'Male', 2, '2026-01-08', 'Mild seasonal allergies; no medication needed.'),
(3, 'Luna', 'Dog', 'German Shepherd Mix', 'Female', 4, '2026-01-10', 'Needs daily exercise and basic leash reinforcement.'),
(4, 'Oliver', 'Cat', 'Domestic Shorthair', 'Male', 1, '2026-01-12', 'Healthy; shy at first but warms up quickly.'),
(5, 'Daisy', 'Dog', 'Beagle', 'Female', 5, '2026-01-15', 'On a grain-sensitive diet.'),
(6, 'Leo', 'Cat', 'Siamese Mix', 'Male', 2, '2026-01-18', 'Healthy and vocal; enjoys interactive toys.'),
(7, 'Coco', 'Dog', 'Poodle Mix', 'Female', 3, '2026-01-20', 'Recently groomed; no medical concerns.'),
(8, 'Charlie', 'Dog', 'Boxer Mix', 'Male', 4, '2026-01-22', 'Scar on left ear from prior injury; fully healed.'),
(9, 'Nala', 'Cat', 'Calico', 'Female', 2, '2026-01-25', 'Healthy; indoor-only recommendation.'),
(10, 'Max', 'Dog', 'Husky Mix', 'Male', 3, '2026-01-27', 'High energy; needs secure fencing.'),
(11, 'Rosie', 'Dog', 'Corgi Mix', 'Female', 4, '2026-02-02', 'Healthy and food motivated.'),
(12, 'Simba', 'Cat', 'Orange Tabby', 'Male', 2, '2026-02-04', 'Dental cleaning completed in January.'),
(13, 'Ruby', 'Dog', 'Pit Bull Mix', 'Female', 3, '2026-02-06', 'Friendly with people; slow introductions to other dogs.'),
(14, 'Jasper', 'Cat', 'Maine Coon Mix', 'Male', 5, '2026-02-10', 'Healthy; long coat needs regular brushing.'),
(15, 'Sadie', 'Dog', 'Golden Retriever Mix', 'Female', 4, '2026-02-14', 'Healthy and calm temperament.'),
(16, 'Finn', 'Dog', 'Terrier Mix', 'Male', 2, '2026-02-18', 'Mild skin sensitivity managed with special shampoo.'),
(17, 'Hazel', 'Cat', 'Tuxedo', 'Female', 3, '2026-02-22', 'Healthy; affectionate lap cat.'),
(18, 'Rocky', 'Dog', 'Rottweiler Mix', 'Male', 5, '2026-02-25', 'Needs experienced handler; obedience classes recommended.'),
(19, 'Penny', 'Dog', 'Chihuahua Mix', 'Female', 2, '2026-03-01', 'Healthy; prefers quieter homes.'),
(20, 'Mochi', 'Cat', 'Domestic Longhair', 'Female', 3, '2026-03-05', 'Healthy; enjoys calm indoor spaces.'),
(21, 'Buster', 'Dog', 'Bulldog Mix', 'Male', 4, '2026-03-08', 'Mild breathing limitations in hot weather.'),
(22, 'Ivy', 'Cat', 'Russian Blue Mix', 'Female', 2, '2026-03-10', 'Healthy; shy but social after acclimation.'),
(23, 'Zoe', 'Dog', 'Australian Shepherd Mix', 'Female', 3, '2026-03-15', 'Needs lots of mental stimulation.'),
(24, 'Toby', 'Dog', 'Dachshund Mix', 'Male', 4, '2026-03-18', 'Healthy; should avoid excessive stair use.');

-- ===================== ADOPTION APPLICATIONS =====================
INSERT INTO adoption_application
(application_id, user_id, pet_id, reviewed_by_staff_id, application_date, household_details, pet_experience, policy_agreement, application_status) VALUES
(1, 3, 1, 2, '2026-02-01', 'Apartment with nearby park; two adults, no children.', 'Grew up with large dogs and currently fosters.', 1, 'Approved'),
(2, 5, 2, 3, '2026-02-02', 'Townhome; one adult and one senior cat.', 'Has cared for cats for 8 years.', 1, 'Approved'),
(3, 8, 3, 5, '2026-02-05', 'House with fenced yard; family of four.', 'Owned a shepherd mix previously.', 1, 'Under Review'),
(4, 1, 4, 3, '2026-02-06', 'Condo; one adult working from home.', 'First-time cat adopter, researched care.', 1, 'Approved'),
(5, 7, 5, 1, '2026-02-08', 'House with fenced yard and teen children.', 'Had two beagles growing up.', 1, 'Rejected'),
(6, 4, 6, 5, '2026-02-09', 'Apartment with screened windows.', 'Owns one older cat, comfortable with introductions.', 1, 'Approved'),
(7, 10, 7, 2, '2026-02-10', 'Suburban home; couple with one child.', 'Helped train family poodle for years.', 1, 'Approved'),
(8, 12, 8, 6, '2026-02-12', 'Townhome with small yard.', 'Previously owned a boxer mix.', 1, 'Approved'),
(9, 2, 9, 3, '2026-02-15', 'Apartment; one adult.', 'Experienced with indoor cats only.', 1, 'Submitted'),
(10, 15, 10, 1, '2026-02-16', 'House with six-foot fence.', 'Owns active breed; ready for daily exercise.', 1, 'Approved'),
(11, 6, 11, 5, '2026-02-18', 'Quiet condo; retired couple.', 'Had small dogs for over 10 years.', 1, 'Under Review'),
(12, 14, 12, 4, '2026-02-20', 'Home with one adult and one child.', 'Has owned two cats; comfortable with vet care.', 1, 'Rejected'),
(13, 9, 13, 2, '2026-02-22', 'House with fenced yard.', 'Volunteers at local dog rescue monthly.', 1, 'Approved'),
(14, 11, 14, 3, '2026-02-24', 'Apartment with one adult.', 'Experienced with long-haired cats.', 1, 'Submitted'),
(15, 13, 15, 5, '2026-02-26', 'House; two adults, no other pets.', 'Previously adopted a golden mix.', 1, 'Approved'),
(16, 16, 16, 6, '2026-03-01', 'Duplex with shared yard.', 'Owned terriers and understands grooming needs.', 1, 'Under Review'),
(17, 18, 17, 4, '2026-03-03', 'Condo; one adult works remotely.', 'Adopted and cared for three cats in past.', 1, 'Approved'),
(18, 20, 18, 1, '2026-03-04', 'Large house with fenced yard.', 'Has experience with large guardian breeds.', 1, 'Rejected'),
(19, 17, 19, 2, '2026-03-06', 'Quiet apartment.', 'Owned a small senior dog before.', 1, 'Submitted'),
(20, 19, 20, 3, '2026-03-08', 'Townhouse; one adult and one teenager.', 'Experienced brushing long-haired cats.', 1, 'Approved'),
(21, 21, 21, 6, '2026-03-09', 'Single-family home.', 'Had bulldog mix for six years.', 1, 'Under Review'),
(22, 22, 22, 4, '2026-03-11', 'Apartment near veterinary clinic.', 'Cat owner for 5 years.', 1, 'Submitted'),
(23, 23, 23, 5, '2026-03-13', 'Farm-style home with acreage.', 'Very experienced with herding breeds.', 1, 'Approved'),
(24, 24, 24, 2, '2026-03-15', 'Ranch home; one adult.', 'Previously owned dachshunds.', 1, 'Under Review'),
(25, 6, 3, 1, '2026-03-17', 'House with large yard.', 'Comfortable with training active dogs.', 1, 'Submitted'),
(26, 4, 5, 2, '2026-03-19', 'Apartment with dog-friendly complex.', 'First-time dog adopter attending obedience classes.', 1, 'Under Review'),
(27, 8, 9, 3, '2026-03-20', 'Condo with one adult and one cat.', 'Experienced introducing cats slowly.', 1, 'Approved'),
(28, 1, 11, 5, '2026-03-22', 'Home with fenced patio.', 'Adopted two small dogs previously.', 1, 'Submitted'),
(29, 7, 16, 6, '2026-03-24', 'Townhome; couple with no children.', 'Owned terriers and comfortable with skin care.', 1, 'Rejected'),
(30, 12, 18, 1, '2026-03-26', 'House with big yard.', 'Worked with large breeds through rescue group.', 1, 'Submitted');

-- ===================== ADOPTION RECORDS =====================
INSERT INTO adoption_record
(adoption_record_id, application_id, user_id, pet_id, staff_id, approval_date, adoption_date, final_decision, notes) VALUES
(1, 1, 3, 1, 2, '2026-02-03', '2026-02-05', 'Approved', 'Home check completed successfully; adoption finalized same week.'),
(2, 2, 5, 2, 3, '2026-02-04', '2026-02-06', 'Approved', 'Resident cat introduction plan provided.'),
(3, 4, 1, 4, 3, '2026-02-08', '2026-02-10', 'Approved', 'Applicant completed first-time adopter counseling.'),
(4, 6, 4, 6, 5, '2026-02-11', '2026-02-13', 'Approved', 'Adopter agreed to indoor-only care plan.'),
(5, 7, 10, 7, 2, '2026-02-13', '2026-02-15', 'Approved', 'Family met grooming and activity expectations.'),
(6, 8, 12, 8, 6, '2026-02-15', '2026-02-17', 'Approved', 'Veterinary reference confirmed.'),
(7, 10, 15, 10, 1, '2026-02-18', '2026-02-20', 'Approved', 'Fence verification completed.'),
(8, 13, 9, 13, 2, '2026-02-25', '2026-02-27', 'Approved', 'Applicant has rescue volunteer experience.'),
(9, 15, 13, 15, 5, '2026-02-28', '2026-03-02', 'Approved', 'Adoption counselor noted excellent fit.'),
(10, 17, 18, 17, 4, '2026-03-05', '2026-03-07', 'Approved', 'Remote worker schedule supports adjustment period.'),
(11, 20, 19, 20, 3, '2026-03-10', '2026-03-12', 'Approved', 'Longhair care instructions reviewed.'),
(12, 23, 23, 23, 5, '2026-03-16', '2026-03-18', 'Approved', 'Applicant demonstrated strong breed knowledge.'),
(13, 27, 8, 9, 3, '2026-03-22', '2026-03-24', 'Approved', 'Second cat introduction plan reviewed.');

SET FOREIGN_KEY_CHECKS = 1;
