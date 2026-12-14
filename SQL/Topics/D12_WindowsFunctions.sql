--Q1. Display all accounts with a row number based on highest balance first.
select Balance,AccountNumber,ROW_NUMBER() over(order by balance desc)  from Accounts 

--Q2. Display all transactions with a row number based on highest transaction amount first.
select TransactionID,Amount,ROW_NUMBER() over (order by amount desc) from Transactions

--Q3. Display all transactions with row numbering restarted for each account, with the highest amount as row number 1.
select TransactionID,AccountID,Amount, ROW_NUMBER() over(Partition By AccountID Order By Amount desc) from Transactions

--Q4. Display all transactions with row numbering restarted for each account, with the latest transaction as row number 1.
select TransactionID,AccountID,Amount,TransactionDate, ROW_NUMBER() over(Partition By AccountID Order By TransactionDate desc) from Transactions


--Q5. Find the latest transaction for every account using ROW_NUMBER()
with LatesTrx as (
select TransactionID,AccountID,Amount,TransactionDate, 
ROW_NUMBER() over(Partition By AccountID Order By TransactionDate desc) as RowNum from Transactions
)
Select * from LatesTrx where RowNum=1

---Q6.Display all accounts with RANK() based on highest balance.
select Balance,AccountNumber,Rank() Over(order by balance desc) from Accounts

--Q7.Display all accounts with DENSE_RANK() based on highest balance.
select Balance,AccountNumber,Dense_rank() Over(order by balance desc) from Accounts

--Q8.Display all transactions with RANK() based on highest amount.
select Amount,Rank() Over (order by amount  desc) from Transactions

--Q9.Display all transactions with DENSE_RANK() based on highest amount.
select Amount,Dense_rank() Over (order by amount  desc) from Transactions


--Q10.Display the account(s) having the second-highest balance using DENSE_RANK().
with secondAB as (
select Balance,AccountNumber,Dense_rank() Over(order by balance desc) as Bal from Accounts)
select * from secondAB where Bal=2

select top 1 Balance,AccountNumber from Accounts  where Balance <(select max(balance) from Accounts ) order by Balance desc


--Q11. Find the highest transaction for each account using ROW_NUMBER().
with HightesTrx as (
select AccountID,Amount,TransactionDate,ROW_NUMBER() Over (Partition by accountid order by amount desc) as RN from Transactions)
select * from HightesTrx where RN=1

--Q12. Find the highest transaction for each account using RANK().
with HightesTrx as (
select AccountID,Amount,TransactionDate,RANK() Over (Partition by accountid order by amount desc) as RN from Transactions)
select * from HightesTrx where RN=1


--Q13. Find the highest transaction for each account using DENSE_RANK().
with HightesTrx as (
select AccountID,Amount,TransactionDate,Dense_rank() Over (Partition by accountid order by amount desc) as RN from Transactions)
select * from HightesTrx where RN=1

--Q14. Find the second-highest transaction for each account using DENSE_RANK().
with SecondHightesTrx as (
select AccountID,Amount,TransactionDate,Dense_rank() Over (Partition by accountid order by amount desc) as RN from Transactions)
select * from SecondHightesTrx where RN=2


--Q15. Find the latest transaction for each customer, not account.
with latestTrx as (
select c.FirstName,c.LastName,t.Amount,t.AccountID,t.TransactionDate,
Row_Number()Over (Partition by c.customerID order by TransactionDate desc) as latest
from Transactions t 
inner join CustomerAccounts ca on t.AccountID=ca.AccountID
inner join Customers c on c.CustomerID=ca.CustomerID)
select * from latestTrx where latest=1