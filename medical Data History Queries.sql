Use project_medical_data_history;
select*from patients;
DESCRIBE patients;
DESCRIBE admissions;
DESCRIBE doctors;
DESCRIBE province_names;
SELECT COUNT(*) AS patients_cnt FROM patients;
SELECT COUNT(*) AS admissions_cnt FROM admissions;
SELECT COUNT(*) AS doctors_cnt FROM doctors;
SELECT COUNT(*) AS provinces_cnt FROM province_names;
##1: First name, last name, and gender of male patients ('M')
SELECT first_name,last_name,gender from patients where gender = 'M';
##2: First name and last name of patients who do not have allergies
SELECT first_name,last_name from patients where allergies is NULL;
##3: First name of patients starting with the letter 'C'
SELECT first_name from patients where first_name like 'C%';
##4: First name and last name of patients with weight from 100 to 120 (inclusive)
SELECT first_name,last_name from patients where weight between 100 and 200;
##5: Replace NULL allergies with 'NKA' (run only when ready to update allergies)
UPDATE patients set allergies = 'NKA'where allergies is NULL;
##6: First name and last name concatenated into one column (full name)
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM patients;
##7: First name, last name, and full province name of each patient
SELECT p.first_name, p.last_name, pr.province_name FROM patients p JOIN province_names pr ON p.province_id = pr.province_id;
##8: Count of patients with birth_date in the year 2010
SELECT COUNT(*) AS patients_2010 FROM patients WHERE YEAR(birth_date) = 2010;
##9: First name, last name, and height of the patient with greatest height
SELECT first_name, last_name, height FROM patients WHERE height = (SELECT MAX(height) FROM patients);
##10: All columns for patient_ids 1, 45, 534, 879, 1000
SELECT * FROM patients WHERE patient_id IN (1, 45, 534, 879, 1000);
select*from admissions;
##11. The total number of admissions
SELECT COUNT(*) AS total_admissions FROM admissions;
##12: Admissions where the patient was admitted and discharged on the same day
SELECT * FROM admissions WHERE admission_date = discharge_date;
##13: Total number of admissions for patient_id 579
SELECT COUNT(*) AS admissions_579 FROM admissions WHERE patient_id = 579;
##14: Unique cities where patients live in province_id 'NS'
SELECT DISTINCT city FROM patients WHERE province_id = 'NS';
##15: First name, last name, and birth date of patients with height > 160 and weight > 70
SELECT first_name, last_name, birth_date FROM patients WHERE height > 160 AND weight > 70;
##16: Unique birth years from patients ordered ascending
SELECT DISTINCT YEAR(birth_date) AS birth_year FROM patients WHERE birth_date IS NOT NULL ORDER BY birth_year ASC;
##17: Unique first names from patients that occur only once
SELECT first_name FROM patients GROUP BY first_name HAVING COUNT(*) = 1;
##18: Patient ID and first name starting and ending with 's' (minimum 6 characters)
SELECT patient_id, first_name FROM patients WHERE first_name LIKE 's%s' AND CHAR_LENGTH(first_name) >= 6;
##19. Unique patients diagnosed with 'Dementia'
SELECT DISTINCT p.patient_id, p.first_name, p.last_name FROM patients as p JOIN admissions as a ON 
p.patient_id = a.patient_id WHERE a.diagnosis = 'Dementia';
##20: Patient first names ordered by character length and then alphabetically
SELECT first_name FROM patients ORDER BY CHAR_LENGTH(first_name) ASC, first_name ASC;
##21: Total male and female patients in a single row
SELECT SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count, SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
 FROM patients;
 ##22: Total male and female patients in a single row (duplicate prompt in brief)
SELECT SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count, SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;
##23: Patients admitted multiple times for the same diagnosis
SELECT patient_id, diagnosis FROM admissions GROUP BY patient_id, diagnosis HAVING COUNT(*) > 1;
##24: Patient count per city ordered by count descending, then city ascending
SELECT city, COUNT(*) AS patient_count FROM patients GROUP BY city ORDER BY patient_count DESC, city ASC;
##25: Combined list of patients and doctors with their role
SELECT first_name, last_name, 'Patient' AS role FROM patients UNION ALL 
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;
##26: Non-null allergies ordered by popularity (highest count first)
SELECT allergies, COUNT(*) AS allergy_count FROM patients WHERE allergies IS NOT NULL
GROUP BY allergies ORDER BY allergy_count DESC;
##27: Patients born in the 1970s ordered from earliest birth_date
SELECT first_name, last_name, birth_date FROM patients WHERE birth_date >= '1970-01-01' AND birth_date < '1980-01-01'
ORDER BY birth_date ASC;
##28: Formatted full name (LASTNAME,firstname) ordered by first_name descending
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS formatted_name FROM patients ORDER BY first_name DESC;
##29: Provinces with total patient height >= 7000
SELECT province_id, SUM(height) AS total_height FROM patients GROUP BY province_id HAVING SUM(height) >= 7000;
##30: Difference between max and min weight for patients with last name 'Maroni'
SELECT MAX(weight) - MIN(weight) AS weight_diff FROM patients WHERE last_name = 'Maroni';
##31: Day of month (1-31) and admission count ordered most to least admissions
SELECT DAY(admission_date) AS day_of_month, COUNT(*) AS admission_count FROM admissions
GROUP BY day_of_month ORDER BY admission_count DESC;
##32: Patient counts by 10-unit weight group ordered by weight group descending
SELECT FLOOR(weight / 10) * 10 AS weight_group, COUNT(*) AS patient_count FROM patients
WHERE weight IS NOT NULL GROUP BY weight_group ORDER BY weight_group DESC;
##33: Patient ID, weight, height, and obesity flag (0/1) using BMI >= 30
SELECT patient_id, weight, height,
CASE WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1 ELSE 0 END AS isObese FROM patients;
select*from doctors;
##34: Patients diagnosed with 'Epilepsy' seen by doctor 'Lisa' with specialty
SELECT p.patient_id, p.first_name, p.last_name, d.specialty FROM patients p JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id WHERE a.diagnosis = 'Epilepsy'AND d.first_name = 'Lisa';