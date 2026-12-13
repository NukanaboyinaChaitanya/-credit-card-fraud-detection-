# Credit Card Fraud & Transaction Risk Analysis

## Project Overview

Credit card fraud is a significant financial risk for payment providers. Identifying fraudulent transaction patterns and understanding transaction behavior can help businesses monitor suspicious activity and make informed risk-management decisions.

This project analyzes **284,807 credit card transactions** using SQL Server, Python, and Power BI to investigate fraud distribution, transaction amounts, time-based patterns, and financial exposure.

The project focuses on data analysis, business insights, and interactive reporting.

## Business Objectives

- Measure fraudulent and legitimate transaction distribution.
- Analyze transaction amounts across different segments.
- Identify transaction segments with higher observed fraud rates.
- Examine fraud patterns across elapsed time intervals.
- Quantify the financial value associated with fraudulent transactions.
- Present key findings through an interactive Power BI dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server | Data analysis, aggregation, segmentation, and ranking |
| Python | Exploratory Data Analysis |
| Pandas | Data manipulation and analysis |
| Matplotlib | Data visualization |
| Power BI | Interactive dashboard and business reporting |
| Excel | Organizing SQL analysis outputs |

## Dataset Information

The dataset contains 284,807 transactions and 31 columns.

**Features:**
- `Time`: Seconds elapsed between each transaction and the first transaction in the dataset.
- `V1–V28`: PCA-transformed numerical features.
- `Amount`: Transaction amount.
- `Class`: Transaction label (0 = Legitimate, 1 = Fraud).

**Dataset distribution:**

| Transaction Type | Count | Percentage |
|---|---:|---:|
| Legitimate | 284,315 | 99.83% |
| Fraud | 492 | 0.17% |
| Total | 284,807 | 100% |

The dataset is highly imbalanced, with fraudulent transactions representing approximately 0.17% of all records.

## Project Workflow

### 1. SQL Analysis – Microsoft SQL Server

Imported the transaction dataset into SQL Server and performed business-oriented analysis.

Key analysis areas:
- Overall transaction KPIs.
- Fraud vs. legitimate transaction comparison.
- Average and total transaction amounts.
- Fraud analysis by transaction amount ranges.
- Top high-value fraudulent transactions.
- Fraud activity by elapsed hour.
- Fraud rate ranking across transaction segments.
- Data quality validation.

### 2. Python – Exploratory Data Analysis

Used Pandas and Matplotlib to explore transaction behavior and validate the SQL findings.

Key activities:
- Dataset structure and data type inspection.
- Missing-value validation.
- Descriptive statistical analysis.
- Fraud distribution analysis.
- Transaction amount comparison.
- Histogram and boxplot visualizations.
- Fraud analysis by transaction amount range.
- Time-based fraud analysis.

### 3. Power BI – Interactive Dashboard

Developed a dashboard to present the analysis through business-focused visualizations.

Planned dashboard components:
- Total transaction KPI.
- Fraud transaction KPI.
- Legitimate transaction KPI.
- Fraud rate KPI.
- Total fraudulent transaction value.
- Fraud vs. legitimate distribution.
- Fraud rate by transaction amount range.
- Average transaction amount by class.
- Fraud activity across elapsed time.

## Key Business Findings

### 1. Fraud Distribution

Out of 284,807 transactions, 492 were identified as fraudulent, representing approximately 0.17% of all transactions.

### 2. Transaction Amount Analysis

The average fraudulent transaction amount was 122.21, compared with 88.29 for legitimate transactions.

However, the median fraudulent transaction amount was 9.25, lower than the legitimate transaction median of 22.00.

### 3. High-Risk Transaction Segment

The 500–999 transaction amount range recorded the highest observed fraud rate at approximately 0.405%.

### 4. Fraud Contribution

Transactions below 100 accounted for 362 fraudulent transactions, representing 73.58% of all fraud cases.

### 5. Financial Exposure

The total value associated with fraudulent transactions was 60,127.97.

Fraudulent transaction value represented approximately 0.239% of the total transaction value.

## Important Observations

- A low overall fraud percentage does not mean fraud risk can be ignored.
- The highest fraud rate and highest fraud count occur in different transaction amount segments.
- The `Time` feature represents elapsed seconds, not actual clock time.
- The `V1–V28` features are anonymized PCA-transformed variables and cannot be directly interpreted as business attributes.
- The dataset does not specify a currency, so transaction values are reported without a currency symbol.

## Conclusion

This project demonstrates an end-to-end data analysis workflow combining SQL querying, Python-based exploratory analysis, and Power BI reporting.

The analysis identifies transaction segments with higher observed fraud rates, quantifies financial exposure, and translates transaction-level data into actionable business insights.

The project highlights practical skills in data cleaning, SQL analysis, exploratory data analysis, data visualization, KPI development, and business reporting.

---
