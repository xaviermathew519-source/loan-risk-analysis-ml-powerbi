use loan_project_db;

-- Overall Default Rate--
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(LoanDefault) AS Total_Defaulters,
    ROUND(SUM(LoanDefault) * 100.0 / COUNT(*), 2) AS Default_Percentage
FROM loan_data;

-- Default Rate by Employment Type --
SELECT 
    EmploymentType,
    COUNT(*) AS Total_Customers,
    SUM(LoanDefault) AS Defaulters,
    ROUND(SUM(LoanDefault) * 100.0 / COUNT(*), 2) AS Default_Rate
FROM loan_data
GROUP BY EmploymentType
ORDER BY Default_Rate DESC;

-- Let’s analyze Loan Purpose risk--
SELECT 
    LoanPurpose,
    COUNT(*) AS Total_Loans,
    SUM(LoanDefault) AS Defaulters,
    ROUND(SUM(LoanDefault) * 100.0 / COUNT(*), 2) AS Default_Rate
FROM loan_data
GROUP BY LoanPurpose
ORDER BY Default_Rate DESC;

-- analyze Credit Score Risk Banding. --
SELECT 
    CASE 
        WHEN CreditScore < 580 THEN 'Poor'
        WHEN CreditScore BETWEEN 580 AND 669 THEN 'Fair'
        WHEN CreditScore BETWEEN 670 AND 739 THEN 'Good'
        WHEN CreditScore BETWEEN 740 AND 799 THEN 'Very Good'
        ELSE 'Excellent'
    END AS Credit_Category,
    
    COUNT(*) AS Total_Customers,
    SUM(LoanDefault) AS Defaulters,
    ROUND(SUM(LoanDefault) * 100.0 / COUNT(*), 2) AS Default_Rate

FROM loan_data
GROUP BY Credit_Category
ORDER BY Default_Rate DESC;

-- check DTI Impact (Debt-to-Income Ratio). --
SELECT 
    CASE 
        WHEN DTIRatio < 0.3 THEN 'Low DTI'
        WHEN DTIRatio BETWEEN 0.3 AND 0.5 THEN 'Medium DTI'
        ELSE 'High DTI'
    END AS DTI_Category,
    
    COUNT(*) AS Total_Customers,
    SUM(LoanDefault) AS Defaulters,
    ROUND(SUM(LoanDefault) * 100.0 / COUNT(*), 2) AS Default_Rate

FROM loan_data
GROUP BY DTI_Category
ORDER BY Default_Rate DESC;


