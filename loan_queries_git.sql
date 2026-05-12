-- =============================================================================
-- BANK LOAN DATA ANALYSIS — SQL QUERIES
-- Author: Riddhi
-- Dataset: bank_loan_data (38,576 records | $435.8M total funded)
-- Goal: KPI development, loan performance analysis, borrower risk segmentation
-- =============================================================================


-- =============================================================================
-- SECTION 1: CORE KPIs
-- =============================================================================

-- 1.1 Total Loan Applications
SELECT COUNT(id) AS Total_Applications 
FROM bank_loan_data;

-- 1.2 Month-to-Date (MTD) Loan Applications
SELECT COUNT(id) AS MTD_Applications 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- 1.3 Previous Month-to-Date (PMTD) Loan Applications
SELECT COUNT(id) AS PMTD_Applications 
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- =============================================================================
-- SECTION 2: FUNDED AMOUNT KPIs
-- =============================================================================

-- 2.1 Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount 
FROM bank_loan_data;

-- 2.2 MTD Total Funded Amount
SELECT SUM(loan_amount) AS MTD_Funded_Amount 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- 2.3 PMTD Total Funded Amount
SELECT SUM(loan_amount) AS PMTD_Funded_Amount 
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- =============================================================================
-- SECTION 3: REPAYMENT KPIs
-- =============================================================================

-- 3.1 Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Received 
FROM bank_loan_data;

-- 3.2 MTD Total Amount Received
SELECT SUM(total_payment) AS MTD_Amount_Received 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- 3.3 PMTD Total Amount Received
SELECT SUM(total_payment) AS PMTD_Amount_Received 
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- =============================================================================
-- SECTION 4: INTEREST RATE & DTI KPIs
-- =============================================================================

-- 4.1 Average Interest Rate (Overall)
SELECT ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate 
FROM bank_loan_data;

-- 4.2 MTD Average Interest Rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS MTD_Avg_Interest_Rate 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- 4.3 PMTD Average Interest Rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS PMTD_Avg_Interest_Rate 
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;

-- 4.4 Average Debt-to-Income Ratio (Overall)
SELECT ROUND(AVG(dti) * 100, 2) AS Avg_DTI 
FROM bank_loan_data;

-- 4.5 MTD Average DTI
SELECT ROUND(AVG(dti) * 100, 2) AS MTD_Avg_DTI 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- 4.6 PMTD Average DTI
SELECT ROUND(AVG(dti) * 100, 2) AS PMTD_Avg_DTI 
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- =============================================================================
-- SECTION 5: GOOD LOAN vs BAD LOAN SEGMENTATION
-- =============================================================================

-- 5.1 Good Loan Percentage
-- Good = Fully Paid OR Current
SELECT
    ROUND(
        COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN id END) * 100.0
        / COUNT(id), 2
    ) AS Good_Loan_Percentage
FROM bank_loan_data;

-- 5.2 Good Loan — Application Count
SELECT COUNT(id) AS Good_Loan_Applications 
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

-- 5.3 Good Loan — Total Funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount 
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

-- 5.4 Good Loan — Total Amount Received
SELECT SUM(total_payment) AS Good_Loan_Amount_Received 
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

-- 5.5 Bad Loan Percentage
-- Bad = Charged Off
SELECT
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0
        / COUNT(id), 2
    ) AS Bad_Loan_Percentage
FROM bank_loan_data;

-- 5.6 Bad Loan — Application Count
SELECT COUNT(id) AS Bad_Loan_Applications 
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

-- 5.7 Bad Loan — Total Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount 
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

-- 5.8 Bad Loan — Total Amount Received
SELECT SUM(total_payment) AS Bad_Loan_Amount_Received 
FROM bank_loan_data
WHERE loan_status = 'Charged Off';


-- =============================================================================
-- SECTION 6: LOAN STATUS BREAKDOWN
-- =============================================================================

-- 6.1 Full Loan Status Summary
SELECT
    loan_status,
    COUNT(id)                       AS Loan_Count,
    SUM(loan_amount)                AS Total_Funded_Amount,
    SUM(total_payment)              AS Total_Amount_Received,
    ROUND(AVG(int_rate) * 100, 2)   AS Avg_Interest_Rate,
    ROUND(AVG(dti) * 100, 2)        AS Avg_DTI
FROM bank_loan_data
GROUP BY loan_status
ORDER BY Loan_Count DESC;

-- 6.2 MTD Loan Status Summary
SELECT
    loan_status,
    SUM(total_payment)  AS MTD_Total_Amount_Received,
    SUM(loan_amount)    AS MTD_Total_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12
GROUP BY loan_status;


-- =============================================================================
-- SECTION 7: TREND ANALYSIS
-- =============================================================================

-- 7.1 Monthly Trend — Applications, Funded, Received
SELECT
    MONTH(issue_date)           AS Month_Number,
    DATENAME(MONTH, issue_date) AS Month_Name,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date);


-- =============================================================================
-- SECTION 8: BORROWER SEGMENTATION
-- =============================================================================

-- 8.1 By State (Geographic Analysis)
SELECT
    address_state               AS State,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
GROUP BY address_state
ORDER BY Total_Loan_Applications DESC;

-- 8.2 By Loan Term
SELECT
    term                        AS Loan_Term,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
GROUP BY term
ORDER BY term;

-- 8.3 By Employment Length
SELECT
    emp_length                  AS Employment_Length,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY Total_Loan_Applications DESC;

-- 8.4 By Loan Purpose
SELECT
    purpose                     AS Loan_Purpose,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
GROUP BY purpose
ORDER BY Total_Loan_Applications DESC;

-- 8.5 By Home Ownership — DEFAULT RATE ANALYSIS
-- Key Finding: Renters show highest default rate (14.57%)
SELECT
    home_ownership,
    COUNT(id)                                                               AS Total_Applications,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END)               AS Defaulted,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0
        / COUNT(id), 2
    )                                                                       AS Default_Rate_Pct
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY Default_Rate_Pct DESC;


-- =============================================================================
-- SECTION 9: RISK ANALYSIS — KEY BUSINESS INSIGHTS
-- =============================================================================

-- 9.1 DTI by Loan Status
-- Finding: Defaulted borrowers have higher average DTI (14.0%) vs Fully Paid (13.17%)
SELECT
    loan_status,
    ROUND(AVG(dti) * 100, 2)    AS Avg_DTI,
    ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate,
    COUNT(id)                   AS Loan_Count
FROM bank_loan_data
GROUP BY loan_status
ORDER BY Avg_DTI DESC;

-- 9.2 High DTI Borrowers — Default Risk
-- Borrowers with DTI > 20% and their default rates
SELECT
    CASE 
        WHEN dti < 0.10 THEN 'Low DTI (<10%)'
        WHEN dti BETWEEN 0.10 AND 0.20 THEN 'Medium DTI (10-20%)'
        ELSE 'High DTI (>20%)'
    END                         AS DTI_Bucket,
    COUNT(id)                   AS Total_Applications,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) AS Defaulted,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0
        / COUNT(id), 2
    )                           AS Default_Rate_Pct
FROM bank_loan_data
GROUP BY
    CASE 
        WHEN dti < 0.10 THEN 'Low DTI (<10%)'
        WHEN dti BETWEEN 0.10 AND 0.20 THEN 'Medium DTI (10-20%)'
        ELSE 'High DTI (>20%)'
    END
ORDER BY Default_Rate_Pct DESC;

-- 9.3 Grade A filter example — Purpose breakdown for high-quality borrowers
SELECT
    purpose                     AS Loan_Purpose,
    COUNT(id)                   AS Total_Loan_Applications,
    SUM(loan_amount)            AS Total_Funded_Amount,
    SUM(total_payment)          AS Total_Amount_Received
FROM bank_loan_data
WHERE grade = 'A'
GROUP BY purpose
ORDER BY Total_Loan_Applications DESC;
