
USE bank_project;
SELECT COUNT(*) FROM loans;

-- KPI 1: Total Loan Amount Funded
SELECT SUM(`Funded Amount`) AS total_funded FROM loans;
-- KPI 2: Total Loans
SELECT COUNT(*) AS total_loans FROM loans;

-- KPI 3: Total Collection
SELECT SUM(`Total Pymnt`) AS total_collection FROM loans;

-- KPI 4: Total Interest
SELECT SUM(`Total Rec int`) AS total_interest FROM loans;
select * from loans;

-- KPI 5: Branch-Wise Interest, Fees, Total Revenue
SELECT `Branch Name`,
       SUM(`Total Rec int`) AS interest,
       SUM(`Total Fees`) AS fees,
       SUM(`Total Rec int` + `Total Fees`) AS total_revenue
FROM loans
GROUP BY `Branch Name`
ORDER BY total_revenue DESC;

-- KPI 6: State-Wise Loan
SELECT `State Name`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `State Name`
ORDER BY funded DESC;

-- KPI 7: Religion-Wise Loan
SELECT `Religion`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Religion`
ORDER BY funded DESC;

-- KPI 8: Product Group-Wise Loan
SELECT `Product Code`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Product Code`
ORDER BY funded DESC;
select * from loans;
-- KPI 9: Disbursement Trend
SELECT `Disbursement Date (Years)`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Disbursement Date (Years)`
ORDER BY `Disbursement Date (Years)`;

-- KPI 10: Grade-Wise Loan
select grade, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Grade`
ORDER BY `Grade`;

-- KPI 11: Default Loan Count
SELECT COUNT(*) AS default_loans
FROM loans
WHERE `Is Default Loan` = 'Y';

-- KPI 12: Delinquent Client Count
SELECT COUNT(DISTINCT `Client id`) AS delinquent_clients
FROM loans
WHERE `Is Delinquent Loan` = 'Y';

-- KPI 13: Delinquent Loan Rate (%)
SELECT ROUND(AVG(`Is Delinquent Loan` = 'Y') * 100, 2) AS delinquency_rate
FROM loans;

-- KPI 14: Default Loan Rate (%)
SELECT ROUND(AVG(`Is Default Loan` = 'Y') * 100, 2) AS default_rate
FROM loans;

-- KPI 15: Loan Status-Wise Loan
SELECT `Loan Status`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Loan Status`
ORDER BY funded DESC;

-- KPI 16: Age Group-Wise Loan
SELECT `Age`, COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY `Age`
ORDER BY `Age`;

-- KPI 17: Loan Maturity (by final repayment year)
SELECT YEAR(DATE_ADD(`Disbursement Date`, INTERVAL `Term (Months)` MONTH)) AS maturity_year,
       COUNT(*) AS total_loans, SUM(`Funded Amount`) AS funded
FROM loans
GROUP BY maturity_year
ORDER BY maturity_year;

-- KPI 18: Not Verified Loans
SELECT COUNT(*) AS not_verified_loans
FROM loans
WHERE `Verification Status` = 'Not Verified';
