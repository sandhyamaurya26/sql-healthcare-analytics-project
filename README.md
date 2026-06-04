# Hospital Health & Pollution Analysis using PostgreSQL

## 📌 Project Overview

This project focuses on analyzing hospital admissions, mortality records, and environmental pollution data using PostgreSQL. The objective is to identify healthcare trends, patient demographics, disease patterns, mortality statistics, and the potential impact of pollution on public health.

The project demonstrates practical SQL skills including data analysis, aggregation, subqueries, window functions, views, and stored procedures.

---

## 🛠️ Technology Used

* PostgreSQL
* SQL
* CSV Dataset
* pgAdmin / PostgreSQL Workbench

---

## 📂 Dataset Description

The project consists of three datasets:

### 1. Hospital Admission Data

Contains patient admission details including:

* Demographic information
* Admission and discharge dates
* ICU stay duration
* Medical conditions and comorbidities
* Laboratory test results
* Treatment outcomes

### 2. Hospital Mortality Data

Contains information about brought-dead cases including:

* Age
* Gender
* Rural/Urban classification
* Date of brought-dead cases

### 3. Pollution Data

Contains environmental indicators such as:

* AQI (Air Quality Index)
* PM2.5 and PM10 concentrations
* NO₂, SO₂, CO, Ozone levels
* Temperature and humidity
* Daily pollution records

---

## 🔍 Analysis Performed

### Hospital Admission Analysis

* Total hospital admissions
* Outcome distribution (Discharge, Expiry, DAMA)
* Monthly admission trends
* Gender-wise patient distribution
* Rural vs Urban patient analysis
* Average hospital stay duration
* Average ICU stay duration
* Age-group based admission analysis
* Alcohol consumption vs patient outcomes
* Mortality among diabetic patients
* Hypertension patient ICU analysis
* Coronary Artery Disease (CAD) statistics
* Hemoglobin analysis for diabetic patients
* Longest ICU stay patients
* Multiple disease analysis
* High-risk patient identification
* Platelet and glucose-based health analysis

---

### Mortality Analysis

* Total mortality records
* Gender distribution
* Rural vs Urban mortality
* Average age of mortality cases
* Minimum and maximum age analysis
* Senior citizen mortality analysis
* Most frequent age groups
* Highest and lowest mortality dates
* Patient age categorization
* Demographic analysis through views

---

### Pollution Analysis

* Total pollution records
* Highest and lowest AQI values
* Most polluted days
* Prominent pollutant frequency analysis
* Seasonal AQI trends
* Monthly AQI ranking
* PM2.5 concentration analysis
* High AQI day identification
* High pollution day monitoring through views

---

## 📊 SQL Concepts Used

### Aggregate Functions

* COUNT()
* AVG()
* MIN()
* MAX()
* ROUND()
* CEIL()

### Grouping & Aggregation

* GROUP BY
* HAVING

### Filtering & Sorting

* WHERE
* ORDER BY
* LIMIT

### Conditional Logic

* CASE WHEN

### Joins & Data Relationships

* Dataset structure analysis and relational database design

### Subqueries

* Single-row subqueries
* Aggregate subqueries
* Nested queries

### Set Operations

* UNION ALL
* EXCEPT

### Window Functions

* RANK()
* ROW_NUMBER()

### Date & Time Functions

* EXTRACT()
* MONTH()
* CURRENT_DATE
* Date-based trend analysis
* Monthly and seasonal analysis

### Database Objects

* Views
* Stored Procedures

### Data Validation & Quality Checks

* NULL value analysis
* Missing data identification
* High-risk patient identification

### Analytical Techniques

* Demographic Analysis
* Outcome Analysis
* Mortality Analysis
* Pollution Trend Analysis
* Risk Assessment
* Age Group Segmentation
* Seasonal Trend Analysis
* Patient Outcome Evaluation

---

## 🗂️ Views Created

* expired_patients
* high_risk_patients
* monthly_admissions_summary
* current_month_treatment
* demographic_information
* vw_senior_citizens
* high_pollution_days

---

## ⚙️ Stored Procedures

### High Risk Patients Procedure

Identifies patients suffering from multiple diseases simultaneously.

### Patient Outcome Procedure

Returns patient counts based on treatment outcomes such as:

* DISCHARGE
* EXPIRY
* DAMA

---

## 🎯 Key Learning Outcomes

Through this project I gained hands-on experience in:

* Real-world healthcare data analysis
* SQL query optimization
* PostgreSQL database design
* Window functions and ranking techniques
* Creating reusable Views and Procedures
* Exploratory Data Analysis using SQL
* Data-driven decision making

---

## 🚀 Future Enhancements

* Dashboard creation using Power BI
* Pollution vs Hospital Admission correlation analysis
* Predictive healthcare analytics
* Automated reporting system
* Interactive healthcare monitoring dashboard

---


## 🔗 Connect With Me

**Sandhya Maurya**

LinkedIn: www.linkedin.com/in/sandhya-mourya-a92475286

Feel free to connect for discussions on SQL, PostgreSQL, Data Analytics, and Healthcare Data Analysis.
