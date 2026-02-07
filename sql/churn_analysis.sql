--validating data
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN OnlineSecurity IS NULL THEN 1 ELSE 0 END) AS null_security
FROM [dbo].[telco_churn_cleaned];

--calculating overall churn_rate
SELECT 
    CAST(AVG(CAST(Churn AS FLOAT)) * 100 AS DECIMAL(5,2)) 
    AS churn_rate_percentage
FROM [dbo].[telco_churn_cleaned];

--calculating total monthly revenue
SELECT 
    CAST(SUM(MonthlyCharges) AS DECIMAL(12,2)) 
    AS total_monthly_revenue
FROM [dbo].[telco_churn_cleaned];

--calculating revenue lost due to churn
SELECT 
    CAST(SUM(MonthlyCharges) AS DECIMAL(12,2)) 
    AS churned_revenue
FROM [dbo].[telco_churn_cleaned]
WHERE Churn = 1;

--calculating churn rate by contract type
SELECT 
    Contract,
    CAST(AVG(CAST(Churn AS FLOAT)) * 100 AS DECIMAL(5,2)) 
    AS churn_rate_percentage
FROM [dbo].[telco_churn_cleaned]
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;

--calculating monthly charges vs churn
SELECT 
    Churn,
    CAST(AVG(MonthlyCharges) AS DECIMAL(10,2)) 
    AS avg_monthly_charges
FROM telco_churn_cleaned
GROUP BY Churn;

--calculating churn by payment method
SELECT 
    PaymentMethod,
    CAST(AVG(CAST(Churn AS FLOAT)) * 100 AS DECIMAL(5,2)) 
    AS churn_rate_percentage
FROM telco_churn_cleaned
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;

--calculating early tenure-churn
SELECT 
    CASE 
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END AS tenure_group,
    CAST(AVG(CAST(Churn AS FLOAT)) * 100 AS DECIMAL(5,2)) 
    AS churn_rate_percentage
FROM telco_churn_cleaned
GROUP BY 
    CASE 
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END
ORDER BY churn_rate_percentage DESC;

--calculating high revenue customers
SELECT TOP 10
    customerID,
    MonthlyCharges,
    tenure,
    Contract
FROM telco_churn_cleaned
ORDER BY MonthlyCharges DESC;




