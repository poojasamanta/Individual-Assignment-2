Zomato Delivery Operations Analytics

Data Analytics for Managers | Individual Assignment

Student Name: Pooja Samanta
Roll Number: 26PGDM145
Programme: PGDM
Industry: Food Delivery & Logistics
Tools: Python | Google Colab | SQLite | GitHub | Kaggle

1. Project Overview

This project analyses Zomato's food delivery operations to understand the factors influencing delivery time.

The study focuses on two important operational factors: road traffic density and multiple deliveries handled by delivery partners.

Using data analytics techniques, the project examines delivery patterns, identifies operational challenges and develops regression models to understand how these factors are associated with delivery duration.

The project uses Python for data analysis, visualisation and regression modelling, while SQLite is used for database management and SQL-based business analysis.

2. Business Problem

Food delivery platforms face operational challenges when delivery partners handle multiple orders, particularly during periods of heavy traffic.

These conditions may increase delivery duration and affect operational efficiency and customer experience.

Zomato needs to understand how traffic conditions and multiple deliveries influence delivery time so that managers can make better decisions regarding order allocation and delivery operations.

3. Research Question

How do multiple deliveries and road traffic density influence food delivery time, and does the impact of multiple deliveries become greater under heavy traffic conditions?

4. Dataset Description

Dataset: Zomato Delivery Operations Analytics Dataset

Dataset Source: Kaggle – Zomato Delivery Operations Analytics

Attribute

Description

Total observations

45,584

Total variables

20

Industry

Food Delivery

Dependent variable

Time_taken (min)

Numerical variables

Delivery partner age, rating, distance, delivery time and others

Categorical variables

Traffic density, weather, vehicle condition, city and others

The dataset contains information relating to delivery partners, delivery conditions, order characteristics and delivery duration.

Dataset licence: Refer to the original Kaggle dataset page for applicable licence information.

5. Objectives of the Study

Analyse the factors influencing food delivery time.

Examine the relationship between traffic density and delivery duration.

Understand how multiple deliveries affect delivery time.

Identify patterns, missing values and outliers through exploratory data analysis.

Develop multiple linear regression models with and without interaction effects.

Compare regression model performance.

Use SQL to extract and analyse operational data.

Develop business recommendations based on analytical findings.

6. Tools and Technologies

Tool

Purpose

Python

Data analysis and statistical modelling

Google Colab

Python notebook execution

Pandas

Data manipulation and cleaning

NumPy

Numerical operations

Matplotlib

Data visualisation

Seaborn

Statistical visualisation

Statsmodels

Regression analysis

Scikit-learn

Model evaluation

SQLite

Database creation and SQL analysis

GitHub

Code management and project portfolio

Kaggle

Dataset and analytical notebook

7. Methodology

A. Python – Data Analysis

The Python analysis follows these stages:

1. Data Loading and Inspection

Importing the dataset.

Understanding dataset dimensions and structure.

Identifying numerical and categorical variables.

2. Data Cleaning and Preprocessing

Identifying missing values.

Checking duplicate records.

Identifying invalid values.

Handling missing values.

Detecting outliers using the IQR method.

Preparing the dataset for analysis.

3. Descriptive Statistics

Mean

Median

Standard deviation

Minimum and maximum

Quartiles

Frequency distribution of categorical variables.

4. Exploratory Data Analysis (EDA)

Examining patterns and relationships between delivery time, traffic density, multiple deliveries, weather conditions, vehicle conditions and other operational variables.

5. Data Visualisation

Using charts and graphs to identify trends, distributions, comparisons and relationships within the dataset.

6. Multiple Linear Regression

Two regression models are developed:

Model 1: Multiple Linear Regression without interaction.

Model 2: Multiple Linear Regression with an interaction between multiple deliveries and road traffic density.

7. Model Evaluation and Comparison

The models are evaluated using:

R-squared

Adjusted R-squared

Regression coefficients

Statistical significance

AIC and BIC

Root Mean Squared Error (RMSE)

Mean Absolute Error (MAE)

8. Business Interpretation

The regression findings are interpreted to understand their operational implications and support managerial decision-making.

B. SQLite – Database and SQL Analysis

SQLite is used to organise and analyse delivery operations data.

The SQL analysis covers:

Database and table creation.

Primary Key and Foreign Key constraints.

SELECT and DISTINCT statements.

WHERE, AND and OR conditions.

ORDER BY and LIMIT.

IN, BETWEEN and LIKE operators.

NULL handling using IS NULL and COALESCE.

Aggregate functions such as COUNT, AVG, MIN, MAX and SUM.

GROUP BY and HAVING.

INNER JOIN and LEFT JOIN.

CASE WHEN and subqueries.

Common Table Expressions (CTEs) and window functions.

The SQL queries are used to examine delivery patterns and generate business insights.

8. Key Business Findings

The analysis highlights the following findings:

Business Indicator

Finding

Overall average delivery time

26.29 minutes

Average delivery time – Low traffic

21.27 minutes

Average delivery time – Jam traffic

31.18 minutes

Average time – No multiple deliveries

22.88 minutes

Average time – One multiple delivery

26.85 minutes

Average time – Two multiple deliveries

40.45 minutes

Average time – Three multiple deliveries

47.82 minutes

Key observations:

Delivery time is considerably higher under Jam traffic conditions compared with Low traffic conditions.

Delivery duration increases as the number of multiple deliveries increases.

Orders involving two or three multiple deliveries have considerably higher average delivery times.

Traffic density and multiple deliveries are important operational factors associated with delivery duration.

The SQL group comparisons provide only partial support for the idea that the effect of multiple deliveries is greater under heavy traffic.

9. Business Recommendations

Based on the analysis, the following recommendations can support delivery operations:

1. Improve Delivery Allocation

Review the allocation of multiple orders to delivery partners, particularly during heavy traffic conditions.

2. Monitor High-Burden Deliveries

Pay special attention to orders involving two or more multiple deliveries, as these groups show considerably higher average delivery times.

3. Traffic-Based Operational Planning

Consider traffic density when planning delivery routes and allocating delivery partners.

4. Improve Operational Monitoring

Use delivery-time patterns and performance indicators to identify operational bottlenecks and improve service efficiency.

10. Project Structure

The repository contains the following project files:

Individual-Assignment-2/
│
├── README.md
│
├── Zomato Delivery Analytics.ipynb
│   └── Python data analysis and regression
│
└── zomato_sql_analysis.sql
    └── SQLite queries and business analysis

Additional datasets, database files and analytical outputs can be maintained in separate folders as the portfolio is expanded.

11. How to Run the Project

Python Analysis

Open the Jupyter Notebook using Google Colab.

Upload the original Zomato dataset.

Execute the notebook cells sequentially.

Review the data cleaning, statistical analysis, visualisations and regression outputs.

SQL Analysis

Open the SQLite database containing the delivery records.

Open the SQL script.

Execute the queries using SQLite.

Review the query outputs and corresponding business interpretations.

12. Project Limitations

The analysis is based on the available dataset and its recorded variables.

Missing and invalid observations may influence the results.

Regression results indicate statistical associations and do not establish causation.

Estimated delivery distance may differ from actual road distance.

The analysis does not capture every external factor affecting delivery operations.

13. Conclusion

This project demonstrates how data analytics can be applied to real-world food delivery operations.

By combining exploratory data analysis, multiple linear regression and SQLite-based querying, the study examines the relationship between traffic density, multiple deliveries and delivery duration.

The findings provide useful insights for understanding delivery delays and identifying opportunities to improve operational planning, delivery allocation and service efficiency.
