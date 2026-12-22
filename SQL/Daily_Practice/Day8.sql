--Day 8 – Question 1: Using Customers, CustomerAccounts, Accounts, and Transactions tables, 
--find the top 3 customers based on their total successful transaction amount during the current month (including today).
--Display CustomerID, FirstName, TotalTransactionAmount, and TransactionRank. Handle duplicate customer-account mappings, 
--calculate the customer-level transaction total, and use DENSE_RANK() in descending order of total transaction amount. 
--Return only customers whose rank is within the top 3 and sort by rank.

with DuplicateCustAccHandler as(
select distinct C.CustomerID,c.FirstName,a.AccountID 
from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID),

CustomerRanking as (
select C.CustomerID,c.FirstName,sum(t.amount) as TotalTrxAmount,
DENSE_RANK() Over (Order by sum(t.amount) desc) as TrxRank
from DuplicateCustAccHandler c
inner join Transactions t on t.AccountID=c.AccountID
where t.Status='Success' and TransactionDate>=DATEFROMPARTS(Year(getdate()),Month(getdate()),1) and
TransactionDate<DATEADD(day,1,cast(getdate() as date))
group by C.CustomerID,c.FirstName)

Select * from CustomerRanking where TrxRank<=3 order by TrxRank

--Day 8 – Question 2: Using Accounts and Transactions tables, find the latest successful transaction for every account.
--Display AccountID, TransactionID, TransactionDate, Amount, and TransactionRank. Use ROW_NUMBER() with PARTITION BY AccountID,
--order by TransactionDate DESC and TransactionID DESC to handle transactions with identical timestamps, 
--and return only the latest transaction for each account. Sort the output by AccountID.

with LatestTrx as (
select a.AccountID,t.TransactionID,t.TransactionDate,t.Amount,
ROW_NUMBER() Over (Partition by a.AccountID Order by t.TransactionDate desc,t.TransactionID desc) as TrxRank  from Accounts a
inner join Transactions t on a.AccountID=t.AccountID
where t.Status='Success'
)
select * from LatestTrx where TrxRank=1
