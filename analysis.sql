
-- 1. View all hospital claims
SELECT *
FROM claims_data;


-- 2. Calculate total billed revenue
SELECT SUM(Billed_Amount) AS Total_Revenue
FROM claims_data;


-- 3. Calculate total payments received
SELECT SUM(Paid_Amount) AS Total_Collections
FROM claims_data;


-- 4. Calculate outstanding amount
SELECT
    SUM(Billed_Amount) - SUM(Paid_Amount)
    AS Outstanding_Amount
FROM claims_data;


-- 5. Count claims by status
SELECT
    Claim_Status,
    COUNT(*) AS Total_Claims
FROM claims_data
GROUP BY Claim_Status;


-- 6. Department-wise revenue
SELECT
    Department,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Paid
FROM claims_data
GROUP BY Department;


-- 7. Find denied claims
SELECT *
FROM claims_data
WHERE Claim_Status = 'Denied';


-- 8. Calculate collection rate
SELECT
    ROUND(
        SUM(Paid_Amount) * 100.0 /
        SUM(Billed_Amount), 2
    ) AS Collection_Rate
FROM claims_data;


-- 9. Find claims with payment delays
SELECT *
FROM claims_data
WHERE Days_To_Pay > 20;


-- 10. Patient type-wise analysis
SELECT
    Patient_Type,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Paid
FROM claims_data
GROUP BY Patient_Type;
