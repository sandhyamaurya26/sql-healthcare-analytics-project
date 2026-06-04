-- Creating Database

CREATE DATABASE hospital_analysis;

-- Creating Tables hospital_admission_data

DROP TABLE IF EXISTS hospital_admission_data;

CREATE TABLE hospital_admission_data (
sno INT PRIMARY KEY,
mrd_no VARCHAR(50),
doa DATE,
dod DATE,
age INT,
gender CHAR(1),
rural_urban CHAR(1),
type_of_admission CHAR(1),
month_year VARCHAR(20),
duration_of_stay INT,
duration_of_icu_stay INT,
outcome VARCHAR(20),
smoking INT,
alcohol INT,
dm INT,
htn INT,
cad INT,
prior_cmp INT,
ckd INT,
hb DECIMAL(5,2),
tlc DECIMAL(5,2),
platelets DECIMAL(6,2),
glucose DECIMAL(5,2),
urea DECIMAL(5),
creatinine DECIMAL(5,2),
bnp DECIMAL(6),
rce INT,
ef DECIMAL(4),
severe_anaemia INT,
anaemia INT,
stable_angina INT,
acs INT,
stemi INT,
atypical_chest_pain INT,
heart_failure INT,
hfref INT,
hfnef INT,
valvular INT,
chb INT,
sss INT,
aki INT,
cva_infract INT,
cva_bleed INT,
af INT,
vt INT,
psvt INT,
congenital INT,
uti INT,
nero_cardiogenic_syncope INT,
orthostatic INT,
infective_endocarditis INT,
dvt INT,
cardiogenic_shock INT,
shock INT,
pulmonary_embolism INT,
chest_infection INT
);


-- Creating Table hospital_mortality_data

DROP TABLE IF EXISTS hospital_mortality_data;

CREATE TABLE hospital_mortality_data (
sr_no DECIMAL(4) PRIMARY KEY,
mrd VARCHAR(20),
age INT,
gender CHAR(1),
rural_urban CHAR(1),
date_of_brought_dead DATE
);

-- Creating Table hospital_pollution_data

DROP TABLE IF EXISTS hospital_pollution_data;

CREATE TABLE hospital_pollution_data (
aqi DECIMAL(5),
pm2_5_avg DECIMAL(4),
pm2_5_min DECIMAL(4),
pm2_5_max DECIMAL(4),
pm10_avg DECIMAL(4),
pm10_min DECIMAL(4),
pm10_max DECIMAL(4),
no2_avg DECIMAL(3),
no2_min INT,
no2_max INT,
nh3_avg INT,
nh3_min INT,
nh3_max INT,
so2_avg INT,
so2_min INT,
so2_max INT,
co_avg INT,
co_min INT,
co_max INT,
ozone_avg INT,
ozone_min INT,
ozone_max INT,
prominent_pollutent VARCHAR(10),
max_temp INT,
min_temp INT,
humidity INT,
date DATE
);

-- Creating Table Table_headings

DROP TABLE IF EXISTS Table_headings;

CREATE TABLE Table_headings(
Table_Heading VARCHAR(100),
Explanatory_Name VARCHAR(100)
);

-- Inserting Records 

COPY hospital_admission_data
FROM 'C:\SANDHYA\Data Analysis\Hospital Data\HDHI Admission Data.csv'
DELIMITER ','
CSV HEADER;

COPY hospital_pollution_data
FROM 'C:\SANDHYA\Data Analysis\Hospital Data\HDHI Pollution Data.csv'
DELIMITER ','
CSV HEADER;

COPY Table_headings
FROM 'C:\SANDHYA\Data Analysis\Hospital Data\table_headings.csv'
DELIMITER ','
CSV HEADER;

-- View of Data 

SELECT * FROM hospital_admission_data;

SELECT * FROM hospital_pollution_data;

SELECT * FROM Table_headings;
