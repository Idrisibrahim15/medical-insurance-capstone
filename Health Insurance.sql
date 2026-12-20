CREATE DATABASE
HealthInsuranceDB
USE HealthInsuranceDB
CREATE TABLE insurance (
age INT,
sex VARCHAR(10),
bmi DECIMAL(5,2),
children INT,
smoker VARCHAR(10),
region VARCHAR(20),
charges DECIMAL(12,2)
);
SELECT TOP 10*
FROM insurance;

SELECT COUNT(*) AS total_records
FROM insurance;

-- Average charges: smokers vs non-smoker
SELECT
smoker,
COUNT(*) AS patient_count,
AVG(charges) AS average_charge
FROM insurance
GROUP BY smoker;
-- Report, The SQL analysis shows a differennce in average insurance charges between the smoking groups. This indicate that smoking status is important variable to consider when examining patterns in insurance charges with this dataset.

-- Age group
SELECT
CASE
WHEN age < 20 THEN 'Under 20'
WHEN age BETWEEN 20 AND 29
THEN '20-29'
WHEN age BETWEEN 30 AND 39
THEN '30-39'
WHEN age BETWEEN 40 AND 49
THEN '40-49'
WHEN age BETWEEN 50 AND 59
THEN '50-59'
ELSE '60+'
END AS age_group,

COUNT(*) AS patient_count,
AVG(charges) AS average_charge
FROM insurance
GROUP BY
CASE
WHEN age < 20 THEN 'Under 20'
WHEN age BETWEEN 20 AND 29
THEN '20-29'
WHEN age BETWEEN 30 AND 39
THEN '30-39'
WHEN age BETWEEN 40 AND 49
THEN '40-49'
WHEN age BETWEEN 40 AND 59
THEN '50-59'
ELSE '60+'
END
ORDER BY average_charge DESC;

-- BMI categories
SELECT
CASE
WHEN bmi < 18.5 THEN 'Underweight'
WHEN bmi < 25 THEN 'Normal'
WHEN bmi < 30 THEN 'Overweight'
ELSE 'Obesity'
END AS bmi_category,
COUNT(*) AS patient_count,
AVG(charges) AS average_charge
FROM insurance
GROUP BY
CASE
WHEN bmi < 18.5 THEN 'Underweight'
WHEN bmi < 25 THEN 'Normal'
WHEN bmi < 30 THEN 'Overweight'
ELSE 'Obesity'
END
ORDER BY average_charge DESC;
-- Reoport "The analysis identified differences in average across BMI categories