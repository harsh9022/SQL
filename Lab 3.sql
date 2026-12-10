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