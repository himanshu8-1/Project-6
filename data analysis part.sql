-- DATA ANALYSIS PART
-- 1. total fraud cases --
SELECT COUNT(*) AS total_fraud_cases
FROM fraud_detection
WHERE tax_evasion_flag = 1;

-- 2.Fraud distribution by occupation --
SELECT occupation, COUNT(*) AS fraud_cases
FROM fraud_detection
WHERE tax_evasion_flag = 1
GROUP BY occupation
ORDER BY fraud_cases DESC;

-- 3.Cities with highest fraud density --
SELECT city,
    SUM(tax_evasion_flag) * 100.0 / COUNT(*) AS fraud_density_percent
FROM fraud_detection
GROUP BY city
ORDER BY fraud_density_percent DESC;

-- 4.People with bank deposits much higher than reported income
SELECT id, city, occupation, reported_income, bank_deposits
FROM fraud_detection
WHERE bank_deposits > 2 * reported_income
ORDER BY bank_deposits DESC;

-- 5.People spending more than they earn
SELECT id, city, occupation, annual_income, expenses
FROM fraud_detection
WHERE expenses > annual_income
ORDER BY (expenses - annual_income) DESC;

-- 6.Foreign account holders and their fraud status
SELECT foreign_account, 
    COUNT(*) AS total_people,
    SUM(tax_evasion_flag) AS fraud_cases,
    ROUND(SUM(tax_evasion_flag) * 100.0 / COUNT(*), 2) AS fraud_rate_percent
FROM fraud_detection
WHERE foreign_account = 1
GROUP BY foreign_account;

-- 7.People with many large transactions
SELECT id, city, occupation, num_large_transactions
FROM fraud_detection
WHERE num_large_transactions > 3
ORDER BY num_large_transactions DESC;

-- 8.How many audited cases were actually frauds
SELECT 
    COUNT(CASE WHEN audit_flag = 1 THEN 1 END) AS total_audited,
    COUNT(CASE WHEN audit_flag = 1 AND tax_evasion_flag = 1 THEN 1 END) AS audited_and_fraud,
    ROUND(
        COUNT(CASE WHEN audit_flag = 1 AND tax_evasion_flag = 1 THEN 1 END) * 100.0 /
        COUNT(CASE WHEN audit_flag = 1 THEN 1 END),
    2) AS fraud_rate_in_audited_percent
FROM fraud_detection;

-- 9.Fraud patterns by age groups
SELECT 
  CASE
    WHEN age < 25 THEN 'Under 25'
    WHEN age BETWEEN 25 AND 40 THEN '25–40'
    WHEN age BETWEEN 41 AND 60 THEN '41–60'
    ELSE 'Above 60'
  END AS age_group,
  COUNT(CASE WHEN tax_evasion_flag = 1 THEN 1 END) AS fraud_cases,
  COUNT(*) AS total_cases,
  ROUND(COUNT(CASE WHEN tax_evasion_flag = 1 THEN 1 END) * 100.0 / COUNT(*), 2) AS fraud_rate_percent
FROM fraud_detection
GROUP BY age_group
ORDER BY fraud_rate_percent DESC;

-- 10.Fraud rates by city and occupation combinations
SELECT city, occupation,
       COUNT(CASE WHEN tax_evasion_flag = 1 THEN 1 END) AS fraud_cases,
       COUNT(*) AS total_people,
       ROUND(COUNT(CASE WHEN tax_evasion_flag = 1 THEN 1 END) * 100.0 / COUNT(*), 2) AS fraud_rate_percent
FROM fraud_detection
GROUP BY city, occupation
ORDER BY fraud_rate_percent DESC;

-- 11.Income Underreporting Analysis
SELECT id, city, occupation, annual_income, reported_income,
       (annual_income - reported_income) AS underreported_amount
FROM fraud_detection
WHERE reported_income < 0.7 * annual_income
ORDER BY underreported_amount DESC;

-- 12.High-Risk Profile Identification
SELECT id, city, occupation, reported_income, bank_deposits, num_large_transactions, foreign_account
FROM fraud_detection
WHERE (bank_deposits > 2 * reported_income
       OR num_large_transactions > 10
       OR foreign_account = 'Yes')
ORDER BY bank_deposits DESC, num_large_transactions DESC;
