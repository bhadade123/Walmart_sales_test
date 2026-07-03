# 🛒 Walmart Sales Data Analysis | End-to-End SQL + Python Project

## 📌 Project Overview

This project demonstrates an end-to-end data analysis workflow using **Python**, **MySQL**, and **PostgreSQL**. The objective is to analyze Walmart sales data, clean and transform it using Python, load it into relational databases, and solve real-world business problems using SQL.

The project covers the complete data analysis lifecycle—from data acquisition using the Kaggle API to data cleaning, feature engineering, database integration, SQL analysis, and project documentation.

---

## 🎯 Objectives

- Download Walmart sales data using the Kaggle API.
- Clean and preprocess the dataset using Python.
- Load the processed data into MySQL and PostgreSQL.
- Perform SQL-based business analysis.
- Generate actionable business insights.
- Showcase SQL, Python, and database skills through a real-world project.

---

# 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| Python | Data Cleaning & Processing |
| Pandas | Data Manipulation |
| NumPy | Numerical Operations |
| SQLAlchemy | Database Connection |
| MySQL | SQL Analysis |
| PostgreSQL | SQL Analysis |
| MySQL Connector | MySQL Connectivity |
| Psycopg2 | PostgreSQL Connectivity |
| Kaggle API | Dataset Download |
| VS Code | Development Environment |
| Git & GitHub | Version Control |

---

# 📂 Dataset

**Dataset Name:** Walmart Sales Dataset

**Source:** Kaggle

The dataset contains Walmart sales transactions, including:

- Invoice ID
- Branch
- City
- Product Category
- Unit Price
- Quantity
- Date
- Time
- Payment Method
- Customer Rating
- Profit Margin

---

# 🚀 Project Workflow

## Step 1: Environment Setup

Configured the development environment using:

- Visual Studio Code
- Python
- MySQL
- PostgreSQL
- Git

Created a structured project folder for better organization.

---

## Step 2: Kaggle API Configuration

Configured the Kaggle API to download datasets directly.

### Steps

- Generated Kaggle API Token
- Downloaded `kaggle.json`
- Stored it inside the `.kaggle` folder
- Downloaded the dataset using:

```bash
kaggle datasets download -d <dataset-path>
```

---

## Step 3: Download Dataset

Downloaded the Walmart Sales dataset using the Kaggle API.

Stored the dataset inside:

```
data/
```

---

## Step 4: Install Required Libraries

Installed the required Python libraries:

```bash
pip install pandas numpy sqlalchemy mysql-connector-python psycopg2
```

---

## Step 5: Load Dataset

Loaded the CSV file into a Pandas DataFrame.

Performed initial inspection using:

- `head()`
- `info()`
- `describe()`
- `shape`
- `columns`

---

## Step 6: Data Cleaning

Performed several preprocessing steps to improve data quality.

### Tasks Performed

- Removed duplicate records
- Handled missing values
- Corrected data types
- Converted dates into proper format
- Cleaned currency values
- Validated the cleaned dataset

---

## Step 7: Feature Engineering

Created new calculated columns.

### Total Amount

```python
Total Amount = Unit Price × Quantity
```

This feature was later used for SQL analysis and business reporting.

---

## Step 8: Load Data into Databases

Connected Python with both databases using SQLAlchemy.

### Databases

- MySQL
- PostgreSQL

Performed:

- Automatic table creation
- Data insertion
- Data validation

---

## Step 9: SQL Analysis

Performed SQL analysis to answer various business questions.

### Sales Analysis

- Total Revenue
- Monthly Sales Trend
- Branch-wise Sales
- City-wise Sales
- Category-wise Sales
- Best Selling Categories

### Customer Analysis

- Average Customer Rating
- Most Preferred Payment Method
- Customer Satisfaction by Branch
- Peak Shopping Hours

### Profit Analysis

- Profit Margin by Category
- Branch Profitability
- Highest Revenue Branch
- Highest Revenue Category

### Time-Based Analysis

- Busiest Day
- Busiest Branch
- Monthly Sales
- Daily Sales Trend
- Hourly Sales Trend

### Advanced SQL

- Common Table Expressions (CTEs)
- Window Functions
- Ranking
- Aggregate Functions
- Subqueries
- Correlated Subqueries

---

# 📊 SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- Aggregate Functions
- CASE
- Date Functions
- String Functions
- Joins
- Subqueries
- Correlated Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- DENSE_RANK()
- ROW_NUMBER()
- IFNULL()
- COALESCE()

---
## 📊 Business Problems Solved

The following business questions were solved using **MySQL** to extract meaningful insights from the Walmart Sales dataset.

---

### 1. Find the different payment methods and calculate:
- Total number of transactions
- Total quantity of products sold for each payment method

#### SQL Query

```sql
SELECT payment_method,
       COUNT(*) AS total_transactions,
       SUM(quantity) AS total_quantity_sold
FROM walmart
GROUP BY payment_method;
```

---

### 2. Identify the highest-rated product category in each branch by calculating the average customer rating.

#### SQL Query

```sql
SELECT branch,
       category,
       AVG(rating) AS avg_rating,
       RANK() OVER (
           PARTITION BY branch
           ORDER BY AVG(rating) DESC
       ) AS ranking
FROM walmart
GROUP BY branch, category;
```

---

### 3. Identify the busiest day for each branch based on the number of transactions.

#### SQL Query

```sql
WITH day_transactions AS (
    SELECT
        branch,
        DAYNAME(STR_TO_DATE(date, '%d/%m/%Y')) AS day_name,
        COUNT(*) AS no_transactions,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS ranking
    FROM walmart
    GROUP BY branch, DAYNAME(STR_TO_DATE(date, '%d/%m/%Y'))
)

SELECT
    branch,
    day_name,
    no_transactions
FROM day_transactions
WHERE ranking = 1;
```

---

### 4. Find the top 5 branches with the highest total sales revenue.

#### SQL Query

```sql
SELECT branch,
       SUM(unit_price * quantity) AS total_sales
FROM walmart
GROUP BY branch
ORDER BY total_sales DESC
LIMIT 5;
```

---

### 5. Find all transactions where the customer rating is higher than the overall average customer rating.

#### SQL Query

```sql
SELECT *
FROM walmart
WHERE rating >
(
    SELECT AVG(rating)
    FROM walmart
);
```

---

### 6. Rank all branches based on their total sales revenue.

#### SQL Query

```sql
SELECT branch,
       SUM(unit_price * quantity) AS total_sales,
       RANK() OVER (
           ORDER BY SUM(unit_price * quantity) DESC
       ) AS sales_rank
FROM walmart
GROUP BY branch;
```

---

### 7. Identify the top-selling product category in each branch based on the quantity sold.

#### SQL Query

```sql
WITH category_sales AS
(
    SELECT
        branch,
        category,
        SUM(quantity) AS total_quantity,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY SUM(quantity) DESC
        ) AS ranking
    FROM walmart
    GROUP BY branch, category
)

SELECT
    branch,
    category,
    total_quantity
FROM category_sales
WHERE ranking = 1;
```

---

### 8. Find the branches whose average customer rating is higher than the company's overall average rating.

#### SQL Query

```sql
SELECT branch,
       AVG(rating) AS avg_rating
FROM walmart
GROUP BY branch
HAVING AVG(rating) >
(
    SELECT AVG(rating)
    FROM walmart
);
```

---

### 9. Identify the top 3 cities that generated the highest revenue.

#### SQL Query

```sql
SELECT city,
       SUM(unit_price * quantity) AS total_revenue
FROM walmart
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 3;
```



# 📁 Project Structure

```
Walmart-Sales-Analysis/
│
├── data/
│   ├── Walmart.csv
│   └── cleaned_walmart.csv
│
├── sql_queries/
│   ├── data_cleaning.sql
│   ├── business_queries.sql
│   ├── advanced_queries.sql
│   └── mysql_queries.sql
│
├── notebooks/
│   └── Walmart_Analysis.ipynb
│
├── screenshots/
│   ├── mysql_results/
│   ├── python_output/
│   └── dashboards/
│
├── main.py
├── requirements.txt
├── README.md
└── LICENSE
```

---

# 📦 Requirements

### Python

- Python 3.8+

### Databases

- MySQL
- PostgreSQL

### Python Libraries

```text
pandas
numpy
sqlalchemy
mysql-connector-python
psycopg2
kaggle
```

---

# ▶️ Getting Started

## Clone the Repository

```bash
git clone https://github.com/your-username/Walmart-Sales-Analysis.git
```

Move into the project directory:

```bash
cd Walmart-Sales-Analysis
```

Install the required libraries:

```bash
pip install -r requirements.txt
```

Configure the Kaggle API and download the dataset.

Run the main script:

```bash
python main.py
```

Open MySQL or PostgreSQL and execute the SQL scripts available in the `sql_queries` folder.

---

# 📷 Project Screenshots

Include screenshots of:

- Dataset
- Python Data Cleaning
- MySQL Tables
- PostgreSQL Tables
- SQL Query Results
- Business Insights
- Power BI Dashboard (Optional)

---

# 💡 Future Enhancements

- Develop an interactive Power BI dashboard.
- Build Tableau visualizations.
- Automate the ETL pipeline.
- Integrate real-time sales data.
- Perform predictive sales forecasting using Machine Learning.
- Deploy the project using Streamlit or Flask.

---

# 🎓 Skills Demonstrated

- SQL
- Advanced SQL
- Python
- Pandas
- Data Cleaning
- Feature Engineering
- MySQL
- PostgreSQL
- SQLAlchemy
- Business Analysis
- Data Analysis
- Problem Solving
- Git & GitHub
