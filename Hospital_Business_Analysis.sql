CREATE DATABASE IF NOT EXISTS hospital_analytics;

USE hospital_analytics;

USE hospital_analytics;

SELECT COUNT(*) FROM hospital_admissions;

USE hospital_analytics;

DROP TABLE hospital_admissions;

SELECT COUNT(*) AS total_records
FROM hospital_analytics.hospital_admissions;

SELECT COUNT(DISTINCT admission_id) AS unique_admissions
FROM hospital_admissions;

SELECT COUNT(DISTINCT patient_id) AS unique_patients
FROM hospital_admissions;

SELECT COUNT(*) - COUNT(DISTINCT admission_id) AS duplicates
FROM hospital_admissions;

DESCRIBE hospital_admissions;

SELECT admission_date, discharge_date
FROM hospital_admissions
LIMIT 10;

ALTER TABLE hospital_admissions
MODIFY COLUMN admission_date DATE,
MODIFY COLUMN discharge_date DATE,
MODIFY COLUMN total_charges DECIMAL(12,2);

DESCRIBE hospital_admissions;

SELECT
    COUNT(*) AS total_admissions,
    COUNT(DISTINCT patient_id) AS total_patients,
    ROUND(AVG(age), 2) AS avg_age,
    ROUND(AVG(length_of_stay), 2) AS avg_stay,
    SUM(total_charges) AS total_charges,
    ROUND(AVG(total_charges), 2) AS avg_charges,
    ROUND(AVG(readmitted_30) * 100, 2) AS readmission_30_rate,
    ROUND(AVG(readmitted_60) * 100, 2) AS readmission_60_rate,
    ROUND(AVG(readmitted_90) * 100, 2) AS readmission_90_rate
FROM hospital_admissions;

SELECT gender,
       COUNT(DISTINCT patient_id) AS total_patients
FROM hospital_admissions
GROUP BY gender;

SELECT
    CASE
        WHEN age < 30 THEN '18-29'
        WHEN age < 45 THEN '30-44'
        WHEN age < 60 THEN '45-59'
        WHEN age < 75 THEN '60-74'
        ELSE '75+'
    END AS age_group,
    COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY age_group
ORDER BY age_group;

SELECT insurance_type,
       COUNT(DISTINCT patient_id) AS total_patients
FROM hospital_admissions
GROUP BY insurance_type
ORDER BY total_patients DESC;

SELECT diagnosis_name,
       COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY diagnosis_name
ORDER BY total_admissions DESC
LIMIT 10;

SELECT diagnosis_name,
       ROUND(AVG(length_of_stay), 2) AS avg_stay
FROM hospital_admissions
GROUP BY diagnosis_name
ORDER BY avg_stay DESC;

SELECT diagnosis_name,
       COUNT(*) AS total_admissions,
       SUM(readmitted_30) AS readmissions,
       ROUND(AVG(readmitted_30) * 100, 2) AS readmission_rate
FROM hospital_admissions
GROUP BY diagnosis_name
ORDER BY readmission_rate DESC
LIMIT 10;

SELECT severity_score,
       COUNT(*) AS total_admissions,
       SUM(readmitted_30) AS readmissions,
       ROUND(AVG(readmitted_30)*100, 2) AS readmission_rate
FROM hospital_admissions
GROUP BY severity_score
ORDER BY severity_score;

SELECT gender,
       ROUND(AVG(readmitted_30)*100, 2) AS readmission_rate
FROM hospital_admissions
GROUP BY gender;

SELECT discharge_disposition,
       COUNT(*) AS total_admissions,
       ROUND(AVG(readmitted_30)*100, 2) AS readmission_rate
FROM hospital_admissions
GROUP BY discharge_disposition
ORDER BY readmission_rate DESC;

SELECT ward,
       COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY ward
ORDER BY total_admissions DESC;

SELECT ward,
       ROUND(AVG(length_of_stay), 2) AS avg_stay
FROM hospital_admissions
GROUP BY ward
ORDER BY avg_stay DESC;

SELECT ward,
       ROUND(AVG(readmitted_30)*100, 2) AS readmission_rate
FROM hospital_admissions
WHERE discharge_disposition <> 'Expired'
GROUP BY ward
ORDER BY readmission_rate DESC;

SELECT physician_id,
       COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY physician_id
ORDER BY total_admissions DESC
LIMIT 10;

SELECT diagnosis_name,
       ROUND(AVG(total_charges), 2) AS avg_charges
FROM hospital_admissions
GROUP BY diagnosis_name
ORDER BY avg_charges DESC
LIMIT 5;

SELECT ward,
       SUM(total_charges) AS total_charges
FROM hospital_admissions
GROUP BY ward
ORDER BY total_charges DESC;

SELECT insurance_type,
       ROUND(AVG(total_charges), 2) AS avg_charges
FROM hospital_admissions
GROUP BY insurance_type
ORDER BY avg_charges DESC;

SELECT severity_score,
       ROUND(AVG(total_charges), 2) AS avg_charges
FROM hospital_admissions
GROUP BY severity_score
ORDER BY severity_score;

SELECT COUNT(*) AS missing_records
FROM hospital_admissions
WHERE admission_id IS NULL
   OR patient_id IS NULL
   OR admission_date IS NULL
   OR discharge_date IS NULL
   OR total_charges IS NULL;
   
   SELECT COUNT(*) AS incorrect_stay
FROM hospital_admissions
WHERE length_of_stay <> 
      DATEDIFF(discharge_date, admission_date);
      
      SELECT COUNT(*) AS invalid_charges
FROM hospital_admissions
WHERE total_charges <= 0;

SELECT COUNT(*) AS invalid_readmission
FROM hospital_admissions
WHERE discharge_disposition = 'Expired'
AND readmitted_30 = 1;
