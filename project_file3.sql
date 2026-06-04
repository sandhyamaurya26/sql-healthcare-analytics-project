SELECT * FROM hospital_mortality_data;

--1. How many total patient records are present in the dataset?
SELECT COUNT(*) AS total_patients 
FROM hospital_mortality_data;

--2. What is the gender distribution of patients (Male vs Female)?
SELECT gender , COUNT(*) AS gender_distribution 
FROM hospital_mortality_data 
GROUP BY gender;

--3. How many patients belong to rural and urban areas?
SELECT rural_urban , COUNT(*) AS distribution 
FROM hospital_mortality_data 
GROUP BY rural_urban 
HAVING rural_urban = 'R' OR rural_urban ='U';

--4. What is the age distribution of patients?
SELECT age , COUNT(*) 
FROM hospital_mortality_data 
GROUP BY age;

--5. Which gender has higher brought dead cases?
SELECT gender , COUNT(*) AS dead_cases 
FROM hospital_mortality_data 
GROUP BY gender 
ORDER BY dead_cases DESC 
LIMIT 1; 

--6. Which area (rural or urban) has more brought dead cases?
SELECT rural_urban, COUNT(*) as dead_cases 
FROM hospital_mortality_data 
GROUP BY rural_urban 
ORDER BY dead_cases 
DESC LIMIT 1;

--7. On which dates were the highest number of brought dead cases recorded?
SELECT date_of_brought_dead,COUNT(*) as highest_no FROM hospital_mortality_data 
GROUP BY date_of_brought_dead 
ORDER BY highest_no DESC
LIMIT 1;

--8. What is the average age of brought dead patients?
SELECT  ROUND(AVG(age),2) AS avg_age FROM hospital_mortality_data ;

--9. What is the minimum and maximum age recorded?
SELECT MIN(age) AS Min_Age , MAX(age) AS Max_Age FROM hospital_mortality_data;

--10. How many patients are above 60 years of age?
SELECT COUNT(*) AS Patients_Above_60_age FROM hospital_mortality_data WHERE age > 60;

--11. Which age appears most frequently in the dataset?
SELECT age FROM hospital_mortality_data 
GROUP BY age 
ORDER BY age DESC 
LIMIT 1;

--12. Which date had the least number of brought dead cases?
SELECT date_of_brought_dead,
       COUNT(*) AS total_cases
FROM hospital_mortality_data
GROUP BY date_of_brought_dead
ORDER BY total_cases
LIMIT 1;

--13. Create a view containing patient demographic information.
CREATE VIEW demographic_information AS 
SELECT sr_no, age, gender, rural_urban FROM hospital_mortality_data;

SELECT * FROM hospital_mortality_data;

--14. Create a view for senior citizen mortality cases (60+)
CREATE VIEW vw_senior_citizens AS
SELECT * FROM hospital_mortality_data
WHERE age >= 60;

SELECT * FROM vw_senior_citizens;

--15. Categorize patients into Child, Adult, and Senior Citizen groups
SELECT
CASE
    WHEN age < 18 THEN 'Child'
    WHEN age BETWEEN 18 AND 59 THEN 'Adult'
    ELSE 'Senior Citizen'
END AS age_category,
COUNT(*) AS total_cases
FROM hospital_mortality_data
GROUP BY age_category;