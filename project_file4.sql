SELECT * FROM hospital_pollution_data;

--1. How many pollution records are available in the dataset?
SELECT COUNT(*) AS pollution_record FROM hospital_pollution_data;

--2. What are the highest and lowest AQI values recorded?
SELECT MIN(aqi) AS lowest_aqi , MAX(aqi) AS highest_aqi FROM hospital_pollution_data;

--3. Which day recorded the highest AQI?
SELECT date FROM hospital_pollution_data WHERE aqi = (SELECT MAX(aqi) FROM hospital_pollution_data );

--4. Which pollutants appeared more than 20 times as the prominent pollutant?
SELECT prominent_pollutent,
       COUNT(*) AS occurrence_count
FROM hospital_pollution_data
GROUP BY prominent_pollutent
HAVING COUNT(*) > 20
ORDER BY occurrence_count DESC;

--5. Find and RANK the top 5 most polluted days.
SELECT date , aqi , 
RANK() OVER(ORDER BY aqi DESC) AS pollution_rank
FROM hospital_pollution_data 
LIMIT 5;

--6. Create a view for high pollution days (AQI > 200).
CREATE OR REPLACE VIEW high_plloution_days AS
SELECT * FROM hospital_pollution_data WHERE aqi > 200 ;

SELECT * FROM hospital_pollution_data;

--7. Find seasonal AQI trends.
SELECT
    CASE
        WHEN MONTH(date) IN (12,1,2) THEN 'Winter'
        WHEN MONTH(date) IN (3,4,5) THEN 'Summer'
        WHEN MONTH(date) IN (6,7,8,9) THEN 'Monsoon'
        WHEN MONTH(date) IN (10,11) THEN 'Post-Monsoon'
    END AS season,
    AVG(aqi) AS avg_aqi
FROM hospital_pollution_data
GROUP BY season
ORDER BY avg_aqi DESC;

--8. Which month had the highest PM2.5 concentration?
SELECT EXTRACT(MONTH FROM date) AS Month FROM hospital_pollution_data
WHERE pm2_5_avg = (SELECT MAX(pm2_5_avg)
FROM hospital_pollution_data); 

--9. Find dates that had high AQI but not high PM2.5.
SELECT date
FROM hospital_pollution_data
WHERE aqi > 200
EXCEPT
SELECT date 
FROM hospital_pollution_data
WHERE pm2_5_avg > 150;

--10. Rank months based on average AQI.
SELECT
    month_no,
    avg_aqi,
    RANK() OVER (ORDER BY avg_aqi DESC) AS aqi_rank
FROM (
    SELECT
        EXTRACT(MONTH FROM date) AS month_no,
        ROUND(AVG(aqi),2) AS avg_aqi
    FROM hospital_pollution_data
    GROUP BY EXTRACT(MONTH FROM date)
);
