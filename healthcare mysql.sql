CREATE DATABASE Healthcare_db;
USE Healthcare_db;

----- Q1 Total Patients ------
SELECT COUNT(*) AS Total_Patients
FROM patient;

---- Q2. Total Doctors ------ 
SELECT COUNT(*) AS Total_Doctors
FROM doctor;

----- Q3. Total Visits ----
SELECT COUNT(*) AS Total_Visits
FROM visit; 

----- Q4. Average Age of Patients ----
SELECT AVG(Age) AS Average_Age
FROM patient;

---- Q5. Top 5 Diagnosed Conditions -----
SELECT Diagnosis, COUNT(*) AS Total_Cases
FROM visit
GROUP BY Diagnosis
ORDER BY Total_Cases DESC
LIMIT 5;

----- Q6. Follow-up Rate ---
SELECT 
(COUNT(CASE WHEN `Follow Up Required` = 'Yes' THEN 1 END) * 100.0 
/ COUNT(*)) AS Followup_Rate
FROM visit;

---- Q7. Treatment Cost Per Visit (Average) ----
SELECT 
AVG(`Direct Treatment Cost ($)`) AS Avg_Treatment_Cost_Per_Visit
FROM treatment;

--- Q8. Total Lab Tests Conducted ----
SELECT COUNT(*) AS Total_Lab_Tests_Conducted
FROM lab_test;

----- Q9. Percentage of Abnormal Lab Results ---
SELECT 
(COUNT(CASE WHEN `Test Result` = 'Abnormal' THEN 1 END) * 100.0 
/ COUNT(*)) AS Abnormal_Result_Percentage
FROM lab_test;

----- Q10. Doctor Workload (Average Patients Per Doctor) -----
SELECT 
ROUND(
(SELECT COUNT(*) FROM patient) /
(SELECT COUNT(*) FROM doctor)
) AS Avg_Patients_Per_Doctor;

---- Q11. Total Revenue -----
SELECT 
ROUND(
SUM(`Amount Billed ($)`) + 
SUM(`Direct Treatment Cost ($)`)
) AS Total_Revenue
FROM billing, treatment;