SHOW DATABASES;
CREATE DATABASE bankingDB;
USE BankingDB;

CREATE TABLE Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);


DROP TABLE Customers;


CREATE TABLE Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10, 2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10, 2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches (
    AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10, 2),
    InterestRate DECIMAL(5, 2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD COLUMN CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

SHOW DATABASES;

USE bankingdb;

ALTER TABLE Accounts
ADD CONSTRAINT fk_accounts_customer
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE Accounts
ADD CONSTRAINT fk_accounts_branch
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

DESCRIBE Accounts;
DESCRIBE Branches;

ALTER TABLE Accounts ADD COLUMN BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT fk_accounts_branch
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Accounts
ADD CONSTRAINT fk_accounts_branch
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_account
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

DESCRIBE Transactions;
DESCRIBE Accounts;
DESCRIBE Loans;

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_account
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

ALTER TABLE Transactions
ADD COLUMN AccountID INT;

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_account
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

ALTER TABLE Accounts
ADD PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT fk_transactions_account
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD CONSTRAINT fk_loans_customer
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE Loans
ADD COLUMN CustomerID INT;

ALTER TABLE Loans
ADD CONSTRAINT fk_loans_customer
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

INSERT INTO Customers
(customerId, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','Rahul@gmail.com','9833245555','1998-04-15');

SELECT * FROM Customers;

INSERT INTO Accounts
(AccountId, CustomerId, AccountType, Balance)
VALUES
(201, 101, 'Savings', 25000);

SELECT * FROM Accounts;

INSERT INTO Customers
(customerId, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(102,'Abhishek','Bhosale','Abhishek@gmail.com','9833246666','1999-10-09'),
(103, 'Sneha', 'Kulkarni', 'Sneha@gmail.com', '9850123456', '2000-02-14'),
(104, 'Sanket', 'Barguje', 'Sanket@gmail.com', '9850127777', '2001-05-14'),
(105, 'Vikram', 'Joshi', 'Vikram@gmail.com', '9923456789', '2002-06-30');

INSERT INTO Accounts
(AccountId, CustomerId, AccountType, Balance)
VALUES
(202, 102, 'Savings', 20000),
(203, 103, 'Savings', 22000),
(204, 104, 'Savings', 35000),
(205, 105, 'Savings', 28000);

INSERT INTO Transactions 
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
  (401, 201, 'Deposit', 5000.00, '2026-12-01'),
  (402, 202, 'Withdrawal', 2000.00, '2026-12-03'),
  (403, 203, 'Deposit', 15000.00, '2026-12-05'),
  (404, 204, 'Transfer', 3500.00, '2026-12-07'),
  (405, 205, 'Deposit', 10000.00, '2026-12-09');
  
DESCRIBE Branches;
DESCRIBE Transactions;
DESCRIBE Loans;

INSERT INTO Branches 
(BranchID, BranchName, YourLocationColumn, YourCodeColumn)
VALUES
(301, 'Kothrud Main Branch', 'Pune', 'BANK0000301'),
(302, 'Shivajinagar Branch', 'Pune', 'BANK0000302'),
(303, 'Andheri West Branch', 'Mumbai', 'BANK0000303'),
(304, 'Indiranagar Branch', 'Bengaluru', 'BANK0000304'),
(305, 'Jirewadi Branch', 'Beed', 'BANK0000305');

DESCRIBE Branches;

INSERT INTO Branches 
(BranchID, BranchName, city)
VALUES
(301, 'Kothrud Main Branch', 'Pune'),
(302, 'Shivajinagar Branch', 'Pune'),
(303, 'Andheri West Branch', 'Mumbai'),
(304, 'Indiranagar Branch', 'Bengaluru'),
(305, 'Jirewadi Branch', 'Beed');

SELECT 'Customers' AS TableName, COUNT(*) AS RowCount FROM Customers
UNION ALL SELECT 'Branches', COUNT(*) FROM Branches
UNION ALL SELECT 'Accounts', COUNT(*) FROM Accounts
UNION ALL SELECT 'Transactions', COUNT(*) FROM Transactions
UNION ALL SELECT 'Loans', COUNT(*) FROM Loans;


DESCRIBE Branches;
DESCRIBE Loans;

INSERT INTO Branches VALUES
  (301, 'Kothrud Main Branch', 'Pune', 'BANK0000301'),
  (302, 'Shivajinagar Branch', 'Pune', 'BANK0000302'),
  (303, 'Andheri West Branch', 'Mumbai', 'BANK0000303'),
  (304, 'Indiranagar Branch', 'Bengaluru', 'BANK0000304'),
  (305, 'Jirewadi Branch', 'Beed', 'BANK0000305');

SELECT 'Customers' AS TableName, COUNT(*) AS RowCount FROM Customers
UNION ALL SELECT 'Branches', COUNT(*) FROM Branches
UNION ALL SELECT 'Accounts', COUNT(*) FROM Accounts
UNION ALL SELECT 'Transactions', COUNT(*) FROM Transactions
UNION ALL SELECT 'Loans', COUNT(*) FROM Loans;

INSERT INTO Loans (LoanID, CustomerID, LoanType, LoanAmount, InterestRate)
VALUES
  (501, 101, 'Personal Loan', 150000.00, 10.50),
  (502, 102, 'Home Loan', 2500000.00, 8.40),
  (503, 103, 'Car Loan', 600000.00, 9.15),
  (504, 104, 'Education Loan', 400000.00, 7.90),
  (505, 105, 'Business Loan', 1200000.00, 11.25);

DESCRIBE Loans;

INSERT INTO Loans VALUES
  (501, 150000.00, 10.50, 101),
  (502, 2500000.00, 8.40, 102),
  (503, 600000.00, 9.15, 103),
  (504, 400000.00, 7.90, 104),
  (505, 1200000.00, 11.25, 105);
  
 DESCRIBE Loans;
 
 SET SQL_SAFE_UPDATES=0

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;
 
SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

USE bankingDB;

UPDATE Accounts
SET Balance = 30000
WHERE AccountID = 201;

SELECT * FROM Accounts
WHERE AccountID = 201;

DELETE FROM Transactions
WHERE TransactionID = 302;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

USE bankingDB;

DELETE FROM Transactions
WHERE AccountID = 202;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts WHERE AccountID = 202;
SELECT * FROM Transactions WHERE AccountID = 202;

SELECT * FROM Accounts;

USE bankingDB;

DELETE FROM Transactions
WHERE TransactionID = 302;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Transactions;
SELECT * FROM Accounts;

use bankingdb;

select * from customers;

select Firstname, Lastname, Email, Phone
From customers;

select * from Accounts;

select AccountID, AccountType, Balance
from Accounts;

select * from Accounts
Where AccountType = 'Savings';

select * from Accounts
Where Balance > 25000;

use bankingdb;

SELECT * FROM transactions LIMIT 0, 1000;

SELECT * FROM transactions
WHERE Amount BETWEEN 5000 AND 20000
LIMIT 0, 1000;

select * from customers;

select * from Customers
where CustomerID IN (101,102,103);

select * from customers
where FirstName like 'R%';

select * from Accounts;

select * from Accounts
Where AccountType = 'current';

select * from Accounts
where Balance < 15000;

SELECT * FROM transactions LIMIT 0, 1000;

select * from transactions
WHERE Amount BETWEEN 1000 AND 10000
Limit 0, 1000;

select * from customers;

select * from customers
where CustomerID in (104,105);

select * from customers
where LastName like 'S%';

select * from Customers
ORDER BY FirstName ASC;

select * from Accounts;

select * from Accounts
ORDER BY Balance DESC;

select DISTINCT AccountType
from Accounts;

select * from Accounts
ORDER BY Balance DESC limit 3;

SELECT * FROM transactions LIMIT 0, 1000;

Select * from Transactions 
limit 5 OFFSET 2 ;

SELECT * FROM customers;

SELECT * FROM customers
ORDER BY LastName ASC;

SELECT * FROM transactions LIMIT 0, 1000;

SELECT * FROM transactions
ORDER BY Amount DESC
LIMIT 5;

SELECT DISTINCT TransactionType
FROM transactions;

SELECT * FROM transactions
LIMIT 4 OFFSET 3;

use bankingDB;

SELECT * FROM Customers;

SELECT * FROM Customers
WHERE Phone IS NULL;

SELECT * FROM Customers
WHERE Email IS NOT NULL;


select * from accounts;

select * from accounts
where Balance is not null;

select accountid,
 balance,
 case
     when balance >= 50000 then 'pemium account'
     when balance >= 25000 then 'standard account'
     else 'basic account'
 end as AccountCategory
from accounts;

DESCRIBE transactions;
SELECT * FROM transactions LIMIT 5;

SHOW COLUMNS FROM transactions;

SELECT
  transactionid,
  accountid,
  amount,
  CASE
    WHEN amount IS NULL THEN 'Unknown'
    WHEN amount >= 50000 THEN 'High Transaction'
    WHEN amount >= 10000 THEN 'Medium Transaction'
    ELSE 'Low Transaction'
  END AS TransactionCategory
FROM transactions
ORDER BY amount DESC
LIMIT 0, 1000;

select accountID, balance, rank() over( order by balance desc) as balancerank from accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT CustomerID,
       AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS Balance_Rank
FROM Accounts;

SELECT AccountID,
       CustomerID,
       Balance,
       SUM(Balance) OVER (ORDER BY AccountID) AS RunningBalanceTotal
FROM Accounts;

SELECT TransactionID,
       AccountID,
       TransactionDate,
       Amount,
       MAX(Amount) OVER () AS MaxTransactionAmount
FROM Transactions;

use bankingDB;
show tables;

select * from customers;

select * from customers where FirstName like 'A%';

select * from customers where Email like '%gmail%';

select * from customers where LastName like '%kar%';

select * from customers where FirstName like 'R%';

select * from customers where email like '%yahoo%';

select * from customers where phone like '%99%';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

SELECT *
FROM Accounts
WHERE AccountType IN ('Salary', 'Savings');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Payment', 'Deposit');

SELECT *
FROM Customers
WHERE CustomerID IN (103, 104);

SELECT *
FROM Accounts
WHERE AccountID IN (1001, 1002, 1005);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY AccountType ASC;

SELECT *
FROM Transactions
ORDER BY Amount DESC;

SELECT *
FROM Customers
ORDER BY DateOfBirth ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT *
FROM Customers
LIMIT 4;

SELECT *
FROM Accounts
ORDER BY AccountID ASC
LIMIT 3 OFFSET 2;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;


SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

use bankingDB;
show tables;

select * from customers;

select FirstName, UPPER(FirstName) as UpperCaseName from customers;

select FirstName, LOWER(FirstName) as LowerCaseName from customers;

select FirstName, Length(FirstName) as NameLength From customers;

select FirstName, LEFT(FirstName,3) as Initials from customers;

select CONCAT(FirstName,'  ',LastName) as FullName from customers;

select ROUNd(1256.75) as Rounded_Value;
select CEIL(1256.25) as ceiling_value;
select FLOOR(1256.75) as Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

use bankingDB;
show tables;

Select LoanID, CustomerID, LoanAmount, RANK() OVER( ORDER BY LoanAmount DESC ) AS LoanRank FROM Loans;

select LoanID, CustomerID, LoanAmount, DENSE_RANK() OVER(ORDER BY LoanAmount DESC ) as DenseRank FROM Loans;

SELECT LoanID, CustomerID, LoanAmount, ROW_NUMBER() OVER( ORDER BY LoanAmount DESC ) AS RowNumber FROM Loans;

select LoanID, CustomerID, LoanAmount, ROW_NUMBER() OVER ( PARTITION BY CustomerID ORDER BY LoanAmount DESC ) as RowNum FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

SELECT a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a
LEFT JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE t.TransactionType = 'Deposit';

SELECT a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a 
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;



