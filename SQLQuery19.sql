
/*
=========================================================
PROJECT: Credit Card Fraud & Transaction Risk Analysis
DATABASE: CreditCardAnalyticsDB
TABLE: dbo.CreditCardTransactions
TOTAL RECORDS: 284,807

TOOLS: Microsoft SQL Server
OBJECTIVE:
Analyze transaction behavior, identify fraud patterns,
measure financial exposure and generate business insights.
=========================================================
*/

USE CreditCardAnalyticsDB;
GO


/*=========================================================
1. TOTAL TRANSACTION COUNT
Business Question:
How many transactions are available for analysis?
=========================================================*/

SELECT
    COUNT(*) AS TotalTransactions
FROM dbo.CreditCardTransactions;
GO


/*=========================================================
2. FRAUD VS LEGITIMATE TRANSACTION DISTRIBUTION
Business Question:
How many transactions are fraudulent and legitimate?
=========================================================*/

SELECT
    Class,
    CASE
        WHEN Class = 1 THEN 'Fraud'
        ELSE 'Legitimate'
    END AS TransactionType,
    COUNT(*) AS TransactionCount
FROM dbo.CreditCardTransactions
GROUP BY Class
ORDER BY Class;
GO


/*=========================================================
3. OVERALL BUSINESS KPIs
Business Question:
What is the overall transaction volume, fraud rate,
total transaction value and average transaction amount?
=========================================================*/

SELECT
    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    SUM(CASE WHEN Class = 0 THEN 1 ELSE 0 END)
        AS LegitimateTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10,2)
    ) AS FraudRatePercentage,

    ROUND(SUM(Amount), 2) AS TotalTransactionValue,

    ROUND(AVG(Amount), 2) AS AverageTransactionAmount

FROM dbo.CreditCardTransactions;
GO


/*=========================================================
4. FRAUD VS LEGITIMATE FINANCIAL ANALYSIS
Business Question:
How do average transaction amounts and total values
differ between fraudulent and legitimate transactions?
=========================================================*/

SELECT
    CASE
        WHEN Class = 1 THEN 'Fraud'
        ELSE 'Legitimate'
    END AS TransactionType,

    COUNT(*) AS TransactionCount,

    CAST(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS TransactionPercentage,

    ROUND(AVG(Amount), 2) AS AverageAmount,

    ROUND(SUM(Amount), 2) AS TotalAmount

FROM dbo.CreditCardTransactions
GROUP BY Class
ORDER BY Class;
GO


/*=========================================================
5. FRAUD FINANCIAL EXPOSURE
Business Question:
What is the total transaction value associated with fraud?
=========================================================*/

SELECT
    COUNT(*) AS FraudTransactionCount,

    ROUND(SUM(Amount), 2) AS TotalFraudTransactionValue,

    ROUND(AVG(Amount), 2) AS AverageFraudAmount,

    ROUND(MIN(Amount), 2) AS MinimumFraudAmount,

    ROUND(MAX(Amount), 2) AS MaximumFraudAmount

FROM dbo.CreditCardTransactions
WHERE Class = 1;
GO


/*=========================================================
6. FRAUD ANALYSIS BY TRANSACTION AMOUNT RANGE
Business Question:
Which transaction amount ranges have higher fraud rates?
=========================================================*/

WITH AmountAnalysis AS
(
    SELECT
        CASE
            WHEN Amount < 100 THEN 'Below 100'
            WHEN Amount < 500 THEN '100 - 499'
            WHEN Amount < 1000 THEN '500 - 999'
            ELSE '1000 and Above'
        END AS AmountRange,

        Amount,
        Class

    FROM dbo.CreditCardTransactions
)

SELECT
    AmountRange,

    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10,3)
    ) AS FraudRatePercentage,

    ROUND(
        SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2
    ) AS FraudTransactionValue

FROM AmountAnalysis
GROUP BY AmountRange
ORDER BY
    CASE AmountRange
        WHEN 'Below 100' THEN 1
        WHEN '100 - 499' THEN 2
        WHEN '500 - 999' THEN 3
        ELSE 4
    END;
GO


/*=========================================================
7. HIGHEST-VALUE FRAUDULENT TRANSACTIONS
Business Question:
What are the ten highest-value fraudulent transactions?
=========================================================*/

SELECT TOP 10
    Time AS ElapsedSeconds,
    Amount,
    Class

FROM dbo.CreditCardTransactions
WHERE Class = 1
ORDER BY Amount DESC;
GO


/*=========================================================
8. TRANSACTION ACTIVITY BY ELAPSED HOUR
Business Question:
How does transaction volume and fraud count vary
across elapsed hours?
NOTE: Time represents elapsed seconds, not clock time.
=========================================================*/

SELECT
    FLOOR(Time / 3600) AS ElapsedHour,

    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    SUM(CASE WHEN Class = 0 THEN 1 ELSE 0 END)
        AS LegitimateTransactions

FROM dbo.CreditCardTransactions
GROUP BY FLOOR(Time / 3600)
ORDER BY ElapsedHour;
GO


/*=========================================================
9. FRAUD RATE BY ELAPSED HOUR
Business Question:
Which elapsed hours have relatively higher fraud rates?
=========================================================*/

SELECT
    FLOOR(Time / 3600) AS ElapsedHour,

    COUNT(*) AS TotalTransactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS FraudTransactions,

    CAST(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10,3)
    ) AS FraudRatePercentage

FROM dbo.CreditCardTransactions
GROUP BY FLOOR(Time / 3600)
ORDER BY FraudRatePercentage DESC;
GO


/*=========================================================
10. RANK AMOUNT RANGES BY FRAUD RATE
Business Question:
Which transaction amount segments have the highest
observed fraud rates?
=========================================================*/

WITH FraudAnalysis AS
(
    SELECT
        CASE
            WHEN Amount < 100 THEN 'Below 100'
            WHEN Amount < 500 THEN '100 - 499'
            WHEN Amount < 1000 THEN '500 - 999'
            ELSE '1000 and Above'
        END AS AmountRange,

        COUNT(*) AS TotalTransactions,

        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
            AS FraudTransactions

    FROM dbo.CreditCardTransactions

    GROUP BY
        CASE
            WHEN Amount < 100 THEN 'Below 100'
            WHEN Amount < 500 THEN '100 - 499'
            WHEN Amount < 1000 THEN '500 - 999'
            ELSE '1000 and Above'
        END
),

RankedAnalysis AS
(
    SELECT
        AmountRange,
        TotalTransactions,
        FraudTransactions,

        CAST(
            100.0 * FraudTransactions / TotalTransactions
            AS DECIMAL(10,3)
        ) AS FraudRate,

        DENSE_RANK() OVER (
            ORDER BY
                1.0 * FraudTransactions / TotalTransactions DESC
        ) AS FraudRateRank

    FROM FraudAnalysis
)

SELECT *
FROM RankedAnalysis
ORDER BY FraudRateRank;
GO


/*=========================================================
11. FRAUD CONTRIBUTION BY AMOUNT RANGE
Business Question:
Which amount segment contributes the largest share
of all fraudulent transactions?
=========================================================*/

WITH FraudSegments AS
(
    SELECT
        CASE
            WHEN Amount < 100 THEN 'Below 100'
            WHEN Amount < 500 THEN '100 - 499'
            WHEN Amount < 1000 THEN '500 - 999'
            ELSE '1000 and Above'
        END AS AmountRange,

        COUNT(*) AS TotalTransactions,

        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
            AS FraudTransactions

    FROM dbo.CreditCardTransactions

    GROUP BY
        CASE
            WHEN Amount < 100 THEN 'Below 100'
            WHEN Amount < 500 THEN '100 - 499'
            WHEN Amount < 1000 THEN '500 - 999'
            ELSE '1000 and Above'
        END
)

SELECT
    AmountRange,

    TotalTransactions,

    FraudTransactions,

    CAST(
        100.0 * FraudTransactions /
        SUM(FraudTransactions) OVER ()
        AS DECIMAL(10,2)
    ) AS ContributionToTotalFraudPercentage

FROM FraudSegments
ORDER BY FraudTransactions DESC;
GO


/*=========================================================
12. DATA QUALITY VALIDATION
Business Question:
Are there missing values, negative amounts or invalid
transaction labels?
=========================================================*/

SELECT
    COUNT(*) AS TotalRows,

    COUNT(DISTINCT Time) AS DistinctTimeValues,

    SUM(CASE WHEN Time IS NULL THEN 1 ELSE 0 END)
        AS MissingTime,

    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END)
        AS MissingAmount,

    SUM(CASE WHEN Class IS NULL THEN 1 ELSE 0 END)
        AS MissingClass,

    SUM(CASE WHEN Amount < 0 THEN 1 ELSE 0 END)
        AS NegativeAmounts,

    SUM(CASE WHEN Class NOT IN (0,1) THEN 1 ELSE 0 END)
        AS InvalidClassValues

FROM dbo.CreditCardTransactions;
GO

/*
=========================================================
END OF SQL ANALYSIS
=========================================================
*/
