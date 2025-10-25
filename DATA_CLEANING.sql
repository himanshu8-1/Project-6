#first i created a databse

create database dc2;
use dc2;
#I loaded data from direct wizard and the table name is tax_evasion

#show table and records
select * from tax_evasion;

#check the column type
describe tax_evasion;

#total rows is 3675
select count(*) from tax_evasion;

#show null values in table and negative values
# I got a total of 252 columns in which null values and negetive values is present
SELECT COUNT(*) as to_be_deleted
FROM tax_evasion 
WHERE id = '' 
   OR id = ' ' 
   OR id = '-9999.0' 
   OR id = -9999.0;

#delete the null values and negative values
SET SQL_SAFE_UPDATES = 0;

DELETE FROM tax_evasion 
WHERE id = '' 
   OR id = ' ' 
   OR id = '-9999.0';

SET SQL_SAFE_UPDATES = 1;

#check the remaining rows in my table i find remaining rows is 3423
SELECT COUNT(*) as remaining_rows FROM tax_evasion;

#change data type numeric to numeric and decimal to decimal
SET SQL_SAFE_UPDATES = 0;

ALTER TABLE tax_evasion 
MODIFY COLUMN id INT,
MODIFY COLUMN age INT,
MODIFY COLUMN annual_income DECIMAL(12,2),
MODIFY COLUMN reported_income DECIMAL(12,2),
MODIFY COLUMN expenses DECIMAL(12,2),
MODIFY COLUMN bank_deposits DECIMAL(12,2),
MODIFY COLUMN num_large_transactions INT,
MODIFY COLUMN foreign_account INT,
MODIFY COLUMN tax_rate_percent DECIMAL(5,2),
MODIFY COLUMN tax_paid DECIMAL(12,2),
modify column audit_flag int,
modify column tax_evasion_flag int;
SET SQL_SAFE_UPDATES = 1;


#check duplicate values in dataset and i found the 127 duplicate values 

SELECT id, COUNT(*) as duplicate_count
FROM tax_evasion 
GROUP BY id
HAVING COUNT(*) > 1;


#remove duplicate values and create a new table 
CREATE TABLE tax_evasion_new AS
SELECT DISTINCT * FROM tax_evasion;

DROP TABLE tax_evasion;

RENAME TABLE tax_evasion_new TO tax_evasion;

#After reomve duplicate values again check duplicate values
SELECT id, COUNT(*) as count 
FROM tax_evasion 
GROUP BY id 
HAVING COUNT(*) > 1;

select count(*) from tax_evasion