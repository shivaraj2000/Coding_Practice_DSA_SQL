--Create a View named HighValueTransactions that displays TransactionID, AccountID, TransactionReference, Amount, 
--and TransactionDate for transactions where Amount is greater than 10,000.
Create view HighValueTransactions 
as 
Select
	TransactionID,
	AccountID,
	TransactionReference,
	Amount,
	TransactionDate 
from Transactions 
where Amount>10000

select * from HighValueTransactions


--Create a View named CustomerTransactionDetails that displays CustomerID, FirstName, LastName, AccountID, TransactionID, Amount,
--and TransactionDate by joining Customers, CustomerAccounts, and Transactions.

CREATE VIEW CustomerTransactionDetails
AS 
SELECT c.CustomerID,
	   C.FirstName,
	   c.LastName,
	   ca.AccountID,
	   t.TransactionID,
	   t.Amount,
	   t.TransactionDate 
FROM Customers c
INNER JOIN CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Transactions t on ca.AccountID=t.AccountID

Select * from CustomerTransactionDetails

--Create a View named HighValueCustomerTransactions that displays CustomerID, FirstName, LastName, AccountID, TransactionID, Amount, 
--and TransactionDate for transactions where Amount is greater than 10,000.
CREATE VIEW HighValueCustomerTransactions
AS 
SELECT c.CustomerID,
	   C.FirstName,
	   c.LastName,
	   ca.AccountID,
	   t.TransactionID,
	   t.Amount,
	   t.TransactionDate 
FROM Customers c
INNER JOIN CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Transactions t on ca.AccountID=t.AccountID 
where t.Amount>10000

select * from HighValueCustomerTransactions

--Create a View named AccountTransactionSummary that displays each AccountID, total transaction amount, average transaction amount, 
--and transaction count using GROUP BY.
create view AccountTransactionSummary
as
Select AccountID,sum(amount) as totalTrxAmount,AVG(amount) as avgTrxAmount, count(transactionid) as totalNoOfTrx
from Transactions 
group by AccountID

Select * from AccountTransactionSummary

--Create a View named HighValueAccounts that displays AccountID and total transaction amount for accounts
--whose total transaction amount is greater than 50,000.
create view HighValueAccounts
as
select AccountID,sum(amount) as totalTrxAmountAccountWise from Transactions group by AccountID having sum(Amount)>25000

Select * from HighValueAccounts

---------------------------------------------------------------------------------------------

--1.Create a View named CustomerTransactionSummary that displays CustomerID, FirstName, LastName, total transaction amount, 
--and transaction count for customers whose total transaction amount is greater than 50,000.
Create view CustomerTransactionSummary as 
SELECT c.CustomerID,c.firstname,c.lastname,sum(t.Amount) as totalTrxSum,count(t.TransactionID) as totalTrxCount
FROM Customers c
INNER JOIN CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Transactions t on ca.AccountID=t.AccountID 
group by C.CustomerID,c.firstname,c.lastname having sum(t.amount)>25000

--2.Create a View named RecentTransactions that displays all transactions that occurred in the last 30 days.
create view RecentTransactions as 
select * from Transactions where transactiondate>=GETDATE()-30


--3.Create a View named AccountTransactionDetails that displays AccountID, TransactionID, TransactionReference, Amount,
--and TransactionDate, and then retrieve only transactions greater than 10,000 from the View.
create view AccountTransactionDetails
as
Select AccountID,TransactionID,TransactionReference,Amount,TransactionDate
from Transactions 

select * from AccountTransactionDetails  where Amount>10000

--4.Create a View named CustomerAccountDetails that displays CustomerID, FirstName, LastName, AccountID, and AccountStatus
--by joining Customers, CustomerAccounts, and Accounts.
create view CustomerAccountDetails as
select c.CustomerID,c.FirstName,c.LastName,ca.AccountID,a.AccountStatus from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID


--5.Create a View named AccountTransactionSummary that displays AccountID, total transaction amount, average transaction amount, 
--and transaction count using GROUP BY.
create view AccountTransactionSummary as
select AccountID,sum(Amount) as totalSum,avg(amount) as avgSum,count(transactionid) as totalTrxCount
from Transactions group by AccountID

--6.Create a View named HighValueAccounts that displays AccountID and total transaction amount for accounts whose
--total transaction amount is greater than 50,000.
create view HighValueAccounts as 
select AccountID,sum(amount) from Transactions group by AccountID having sum(amount)>50000


--7.Create a View named CustomerHighValueTransactions that displays CustomerID, FirstName, LastName, TransactionID, Amount,
--and TransactionDate for transactions greater than 10,000.
create view CustomerHighValueTransactions as
SELECT c.CustomerID,c.firstname,c.lastname,t.TransactionID,t.Amount,t.TransactionDate
FROM Customers c
INNER JOIN CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Transactions t on ca.AccountID=t.AccountID 
where t.Amount>10000

--8.Create a View named AccountLatestTransaction that returns the latest transaction for each AccountID using ROW_NUMBER().
create view AccountLatestTransaction as
with LatestAccountTrx as(
select TransactionID, AccountID,amount,TransactionDate,
ROW_NUMBER() over(partition by accountid order by transactiondate desc, transactionid desc) as rn from Transactions)
select * from LatestAccountTrx where rn=1

--9.Create a View named CustomerTransactionCount that displays CustomerID, FirstName, LastName, and total number of transactions for each customer.
create view CustomerTransactionCount as 
select  c.CustomerID,c.firstname,c.lastname,count(t.transactionid)
FROM Customers c
INNER JOIN CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Transactions t on ca.AccountID=t.AccountID 
group by c.customerid,c.firstname,c.lastname

--10.Create a View named HighRiskTransactions that displays TransactionID, AccountID, Amount, RuleID, RuleName, RiskScore, 
--and Status for transactions having RiskScore greater than or equal to 80 by joining Transactions and STRTransactions.
create view HighRiskTransactions as
select  t.TransactionID,t.AccountID,t.Amount,s.RuleID,s.RuleName,s.RiskScore,s.Status from Transactions t 
inner join STRTransactions s on t.TransactionID=s.TransactionID where s.RiskScore>=80