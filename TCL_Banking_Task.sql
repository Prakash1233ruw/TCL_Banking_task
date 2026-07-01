CREATE DATABASE bank_db;

USE bank_db;

CREATE TABLE accounts (
    account_no INT PRIMARY KEY,
    customer_name VARCHAR(30),
    account_type VARCHAR(20),
    balance DECIMAL(10,2)
);
INSERT INTO accounts VALUES
(1001,'Ellie','Savings',50000),
(1002,'John','Savings',30000),
(1003,'Sarah','Current',75000),
(1004,'David','Savings',25000),
(1005,'Emma','Current',60000);

SELECT account_no, customer_name, balance
FROM accounts;

START TRANSACTION;

SELECT * FROM accounts;

START TRANSACTION;

UPDATE accounts
SET balance = balance - 10000
WHERE account_no = 1001;

UPDATE accounts
SET balance = balance + 10000
WHERE account_no = 1002;

COMMIT;
SELECT account_no, customer_name, balance
FROM accounts;

START TRANSACTION;

SELECT * FROM accounts;

UPDATE accounts
SET balance = balance - 20000
WHERE account_no = 1003;

-- System crashes here

ROLLBACK;
SELECT account_no, customer_name, balance
FROM accounts;

START TRANSACTION;

-- Deposit to John
UPDATE accounts
SET balance = balance + 5000
WHERE account_no = 1002;

SAVEPOINT sp1;

-- Deposit to Emma
UPDATE accounts
SET balance = balance + 8000
WHERE account_no = 1005;

SAVEPOINT sp2;

-- Withdraw from David
UPDATE accounts
SET balance = balance - 3000
WHERE account_no = 1004;

-- Undo only last operation
ROLLBACK TO sp2;

COMMIT;
SELECT * FROM accounts;


START TRANSACTION;
use bank_db;
UPDATE accounts
SET balance = balance + 2000
WHERE account_no = 1001;

SAVEPOINT s1;

UPDATE accounts
SET balance = balance + 3000
WHERE account_no = 1002;

SAVEPOINT s2;

UPDATE accounts
SET balance = balance + 4000
WHERE account_no = 1003;

SAVEPOINT s3;

UPDATE accounts
SET balance = balance - 1000
WHERE account_no = 1005;

ROLLBACK TO s2;

COMMIT;
SELECT * FROM accounts;

START TRANSACTION;

UPDATE accounts
SET balance = balance + 1000
WHERE account_no = 1004;

SAVEPOINT sp_test;

UPDATE accounts
SET balance = balance + 2000
WHERE account_no = 1005;

RELEASE SAVEPOINT sp_test;

COMMIT;
SELECT * FROM accounts;

SELECT *
FROM accounts
WHERE balance =
(
SELECT MAX(balance)
FROM accounts
);

SELECT *
FROM accounts
WHERE balance =
(
SELECT MIN(balance)
FROM accounts
);

SELECT SUM(balance) AS total_bank_balance
FROM accounts;

SELECT AVG(balance) AS average_balance
FROM accounts;

SELECT *
FROM accounts
WHERE account_type='Savings';

SELECT *
FROM accounts
WHERE account_type='Current';




