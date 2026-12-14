USE AMLBANKINGDB;

INSERT INTO Customers (FullName,Phone,Email,PAN,DateOfBirth,CountryCode) VALUES
('Rajesh Kumar','9876543210','rajesh@gmail.com','ABCDE1234F','1995-05-15','IN'),
('Arun Kumar','9876543211','arun@gmail.com','FGHIJ5678K','1998-08-20','IN');

SELECT * FROM Customers;

INSERT INTO Accounts (CustomerID,AccountNumber,AccountType,Balance,CurrencyCode) VALUES
(111,'100000011','SAVINGS',500,'INR');

SELECT * FROM Accounts;

INSERT INTO Accounts (CustomerID,AccountNumber,CurrencyCode) VALUES
(1,'100000003','INR');

BEGIN TRANSACTION;

INSERT INTO Accounts
    (CustomerID, AccountNumber, AccountType, Balance, CurrencyCode)
VALUES
    (1, '999999999', 'SAVINGS', 1000, 'INR');

SELECT *
FROM Accounts
WHERE AccountNumber = '999999999';

ROLLBACK;

SELECT *
FROM Accounts
WHERE AccountNumber = '999999999';

select * from transactions
select * from Accounts

insert into transactions (TransactionReference,AccountID,TransactionType,Direction,DebitPartyName,
CreditPartyName,Amount,CurrencyCode,TransactionDate)
values 
('TRX00001',1,'DEPOSIT','DEBIT','Shivaraj',null,200.54,'INR','2026-12-13')

insert into transactions (TransactionReference,AccountID,TransactionType,Direction,DebitPartyName,
CreditPartyName,Amount,CurrencyCode,TransactionDate)
values 
('TRX00002',1,'DEPOSIT','CREDIT',null,'Sachin',2001.54,'INR','2026-12-13')

insert into transactions (TransactionReference,AccountID,TransactionType,Direction,DebitPartyName,
CreditPartyName,Amount,CurrencyCode,TransactionDate)
values 
('TRX00003',1,'DEPOSIT','DEBIT','Manju','Sachin',2011.54,'INR','2026-12-13')


insert into transactions (TransactionReference,AccountID,TransactionType,Direction,DebitPartyName,
CreditPartyName,Amount,CurrencyCode,TransactionDate,TransactionStatus)
values 
('TRX00004',1,'DEPOSIT','DEBIT','Bhargav','Sachin',100,'INR','2026-12-13','BGV')