SELECT * FROM hospital_admission_data;

--1. What is the total number of hospital admissions?
SELECT COUNT(*) AS total_no FROM hospital_admission_data;

--2. What is the patient distribution based on outcome (Discharge vs Expiry vs Dama )?
SELECT outcome, COUNT(*) AS distribution FROM hospital_admission_data GROUP BY outcome;

--3. Which month had the highest number of hospital admissions?
SELECT month_year, COUNT(*) AS total_admissions
FROM hospital_admission_data
GROUP BY month_year
ORDER BY total_admissions DESC
LIMIT 1;

--4. What is the gender-wise distribution of patients?
SELECT gender, COUNT(*) AS distribution FROM hospital_admission_data GROUP BY gender;

--5. What is the distribution of patients from rural and urban areas?
SELECT rural_urban , COUNT(*) AS distribution FROM hospital_admission_data 
GROUP BY rural_urban;

--6. What is the average duration of hospital stay?
SELECT CEIL(AVG(duration_of_stay)) AS avg_duration_of_stay 
FROM hospital_admission_data;

--7. What is the average duration of ICU stay?
SELECT CEIL(AVG(duration_of_icu_stay)) AS avg_ICU_stay FROM hospital_admission_data;

--8. Which age group had the highest number of admissions?
SELECT 
CASE
    WHEN age < 20 THEN '0-19'
    WHEN age BETWEEN 20 AND 40 THEN '20-40'
    WHEN age BETWEEN 41 AND 60 THEN '41-60'
    ELSE '60+'
END AS age_group,

COUNT(*) AS total_admissions

FROM hospital_admission_data

GROUP BY age_group
ORDER BY total_admissions DESC
LIMIT 1; 

--9. Is there any relationship between alcohol consumption and patient outcome?
SELECT 
    alcohol,
    outcome,
    COUNT(*) AS total_patients
FROM hospital_admission_data
GROUP BY alcohol, outcome
ORDER BY alcohol , total_patients DESC;

--10. What is the mortality count among diabetic (DM) patients?
SELECT COUNT(*) AS mortality_count FROM hospital_admission_data WHERE outcome = 'EXPIRY' AND dm = 1;

--11. What is the average ICU stay duration for hypertension (HTN) patients?
SELECT CEIL(AVG(duration_of_icu_stay)) AS avg_icu_stay FROM hospital_admission_data WHERE htn = 1;

--12. What is the total number of patients diagnosed with Coronary Artery Disease (CAD)?
SELECT COUNT(*) AS total_diagnosed_patients FROM hospital_admission_data WHERE cad=1;

--13. Find the average haemoglobin (HB) level among diabetic patients.
SELECT ROUND(AVG(hb),2) AS avg_hb
FROM hospital_admission_data
WHERE dm = 1;

--14. Find the top 5 patients no. with the longest ICU stay.
SELECT sno,duration_of_icu_stay FROM hospital_admission_data ORDER BY duration_of_icu_stay DESC LIMIT 5;

--15. Find the count of patients having both HTN and CAD.
SELECT COUNT(*) AS total_patients FROM hospital_admission_data WHERE htn = 1 AND cad = 1;

--16. Find the average glucose level of patients who expired.
SELECT round(AVG(glucose),2) AS avg_glucose_level FROM hospital_admission_data WHERE outcome = 'EXPIRY';

--17. Find the number of patients with both smoking and alcohol habits.
select COUNT(*) AS total_patients FROM hospital_admission_data WHERE smoking=1 AND alcohol=1;

--18. Find patients whose glucose level is higher than the average glucose level of diabetic patients.
SELECT *
FROM hospital_admission_data
WHERE glucose > (
    SELECT AVG(glucose)
    FROM hospital_admission_data
    WHERE dm = 1
);

--19. Find the number of patients who have more than 4 diseases simultaneously.
SELECT COUNT(*) AS patients_with_multiple_diseases
FROM hospital_admission_data
WHERE 
(
dm + htn + cad + prior_cmp + ckd +
severe_anaemia + anaemia + stable_angina +
ACS + STEMI + Atypical_chest_pain +
HEART_FAILURE + HFREF + HFNEF + VALVULAR +
CHB + SSS + AKI + CVA_INFRACT + CVA_BLEED +
AF + VT + PSVT + CONGENITAL + UTI +
NERO_CARDIOGENIC_SYNCOPE + ORTHOSTATIC +
INFECTIVE_ENDOCARDITIS + DVT +
CARDIOGENIC_SHOCK + SHOCK +
PULMONARY_EMBOLISM + CHEST_INFECTION
) > 4;

--20. Find the count of patients whose platelet count is below average but glucose is above average.
SELECT count(*) as patients_count FROM hospital_admission_data 
WHERE platelets < (SELECT avg(platelets) from hospital_admission_data) AND 
glucose > (SELECT AVG(glucose) FROM hospital_admission_data);

--21. Find the disease from DM,HTN,CAD,CKD most common among patients below average age .
SELECT 'DM' AS disease, COUNT(*) AS total_patients
FROM hospital_admission_data
WHERE age < (SELECT AVG(age) FROM hospital_admission_data)
AND dm = 1

UNION ALL

SELECT 'HTN', COUNT(*)
FROM hospital_admission_data
WHERE age < (SELECT AVG(age) FROM hospital_admission_data)
AND htn = 1

UNION ALL

SELECT 'CAD', COUNT(*)
FROM hospital_admission_data
WHERE age < (SELECT AVG(age) FROM hospital_admission_data)
AND cad = 1

UNION ALL

SELECT 'CKD', COUNT(*)
FROM hospital_admission_data
WHERE age < (SELECT AVG(age) FROM hospital_admission_data)
AND ckd = 1

ORDER BY total_patients DESC
LIMIT 1;

--22. find the number of patients with severe anaemia and anaemia give the distribution.
SELECT 'Severe Anaemia' AS anaemia_type,
COUNT(*) AS distribution
FROM hospital_admission_data
WHERE severe_anaemia = 1

UNION ALL

SELECT 'Anaemia',
COUNT(*)
FROM hospital_admission_data
WHERE anaemia = 1;

--23. Rank patients based on longest hospital stay.
SELECT sno,mrd_no,duration_of_stay,
RANK() OVER(
    ORDER BY duration_of_stay DESC
) AS stay_rank
FROM hospital_admission_data;

--24. Find the top 2 oldest patients in each admission type.
SELECT * FROM ( 
   SELECT sno, mrd_no,type_of_admission,age,
    ROW_NUMBER() OVER(
        PARTITION BY type_of_admission
        ORDER BY age DESC
   ) AS age_rank
   FROM hospital_admission_data
) AS ranked_patients
WHERE age_rank <= 2;

--25. Find patients having NULL or missing values in important medical columns.
SELECT *
FROM hospital_admission_data

WHERE hb IS NULL
OR glucose IS NULL
OR creatinine IS NULL
OR platelets IS NULL
OR urea IS NULL
OR BNP IS NULL
OR ef IS NULL;

--26. Expired Patients view 
CREATE VIEW expired_patients AS
SELECT *
FROM hospital_admission_data
WHERE outcome = 'EXPIRY';

SELECT * FROM expired_patients;

--27. High risk patients view 
CREATE VIEW high_risk_patients AS
SELECT *,
(
dm + htn + cad + prior_cmp + ckd +
severe_anaemia + anaemia + stable_angina +
ACS + STEMI + Atypical_chest_pain +
HEART_FAILURE + HFREF + HFNEF + VALVULAR +
CHB + SSS + AKI + CVA_INFRACT + CVA_BLEED +
AF + VT + PSVT + CONGENITAL + UTI +
NERO_CARDIOGENIC_SYNCOPE + ORTHOSTATIC +
INFECTIVE_ENDOCARDITIS + DVT +
CARDIOGENIC_SHOCK + SHOCK +
PULMONARY_EMBOLISM + CHEST_INFECTION
) AS disease_count

FROM hospital_admission_data

WHERE
(
dm + htn + cad + prior_cmp + ckd +
severe_anaemia + anaemia + stable_angina +
ACS + STEMI + Atypical_chest_pain +
HEART_FAILURE + HFREF + HFNEF + VALVULAR +
CHB + SSS + AKI + CVA_INFRACT + CVA_BLEED +
AF + VT + PSVT + CONGENITAL + UTI +
NERO_CARDIOGENIC_SYNCOPE + ORTHOSTATIC +
INFECTIVE_ENDOCARDITIS + DVT +
CARDIOGENIC_SHOCK + SHOCK +
PULMONARY_EMBOLISM + CHEST_INFECTION
) > 4;

SELECT * FROM high_risk_patients;

--28. Monthly Admission summary view 
CREATE VIEW monthly_admissions_summary AS
SELECT 
    month_year,
    COUNT(*) AS total_admissions
FROM hospital_admission_data
GROUP BY month_year;

SELECT * FROM monthly_admissions_summary

--29. Current Month Treatement view of patients
CREATE VIEW current_month_treatment AS
SELECT COUNT(*) AS patients_under_treatment
FROM hospital_admission_data
WHERE EXTRACT(MONTH FROM doa) = EXTRACT(MONTH FROM CURRENT_DATE)
AND EXTRACT(YEAR FROM doa) = EXTRACT(YEAR FROM CURRENT_DATE)
AND dod IS NULL;


SELECT * FROM current_month_treatment;

--30. Stored procedure of high risk patients
CREATE OR REPLACE PROCEDURE high_risk_patients_proc()
LANGUAGE plpgsql
AS $$
BEGIN
RAISE NOTICE 'Patients with more than 4 diseases: %',
(
SELECT COUNT(*)
FROM hospital_admission_data
WHERE
(
dm + htn + cad + prior_cmp + ckd +
severe_anaemia + anaemia + stable_angina +
ACS + STEMI + Atypical_chest_pain +
HEART_FAILURE + HFREF + HFNEF + VALVULAR +
CHB + SSS + AKI + CVA_INFRACT + CVA_BLEED +
AF + VT + PSVT + CONGENITAL + UTI +
NERO_CARDIOGENIC_SYNCOPE + ORTHOSTATIC +
INFECTIVE_ENDOCARDITIS + DVT +
CARDIOGENIC_SHOCK + SHOCK +
PULMONARY_EMBOLISM + CHEST_INFECTION
) > 4
);
END;
$$;

CALL high_risk_patients_proc();

--31. Procedure to count total patients based on outcome
CREATE OR REPLACE PROCEDURE patient_by_outcome(
    patient_outcome VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
RAISE NOTICE 'Total Patients: %',
(
SELECT COUNT(*)
FROM hospital_admission_data
WHERE outcome = patient_outcome
);
END;
$$;

CALL patient_by_outcome('EXPIRY');
CALL patient_by_outcome('DISCHARGE');
CALL patient_by_outcome('DAMA');
