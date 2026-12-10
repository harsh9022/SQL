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

