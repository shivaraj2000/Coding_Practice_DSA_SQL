--1.Find the total transaction amount across all transactions and display it alongside every transaction.
select TransactionDate,TransactionReference,Amount, sum(Amount) over() as TotalAmount from Transactions

--2.Find the total transaction amount for each AccountID and display it alongside every transaction.
select TransactionDate,TransactionReference,Amount, 
sum(Amount) over(partition by accountid) as TotalAmountAccountWise from Transactions

--3.Find the average transaction amount for each AccountID and display it alongside every transaction.
select TransactionDate,TransactionReference,Amount, avg(Amount) over(partition by accountid) as AvgAmount from Transactions

--4.Find the number of transactions for each AccountID and display it alongside every transaction.
select TransactionDate,TransactionReference,Amount, 
count(*) over(partition by accountid) as NoOfTrx from Transactions


--5.Calculate the running total of transaction amounts for each AccountID ordered by TransactionDate.
select TransactionDate,TransactionReference,Amount, sum(amount)
over(partition by accountid order by transactiondate) from Transactions

--6.Calculate the running average of transaction amounts for each AccountID ordered by TransactionDate.
select TransactionDate,TransactionReference,Amount, avg(amount)
over(partition by accountid order by transactiondate) from Transactions

--7.Calculate the running transaction count for each AccountID ordered by TransactionDate.
select TransactionDate,TransactionReference,Amount, count(*)
over(partition by accountid order by transactiondate) from Transactions


--8.Display both the total transaction amount and running total for each AccountID.
select TransactionDate,TransactionReference,Amount,sum(amount)
over(partition by accountid order by transactiondate) as RunningAmount,
sum(amount) over(partition by accountid) as TotalAmount  from Transactions

--9.Display the difference between each transaction amount and its AccountID's average transaction amount.
select TransactionDate,TransactionReference,Amount-avg(amount)
over(partition by accountid) as Difference from Transactions

--10.Find all transactions where the transaction amount is greater than the average transaction amount of that AccountID.
with avgTrxAmount as (
select TransactionDate,TransactionReference,Amount,avg(amount)
over(partition by accountid) as AvgAccountAmount from Transactions)
select * from avgTrxAmount where Amount>AvgAccountAmount

----------------------------------------------------------------------------------------

--1.Find the latest transaction for each AccountID using ROW_NUMBER().
with latestTrx as(
select accountid,TransactionReference,Amount,TransactionDate,
ROW_NUMBER() over(partition by accountid order by transactiondate desc) as rn from Transactions)
Select * from latestTrx where rn=1

--2.Find the second-highest transaction amount for each AccountID using DENSE_RANK().
with SecondHighest as (
select accountid,TransactionReference,Amount,TransactionDate,DENSE_RANK()
over(partition by accountid  order by amount desc) as rn from Transactions)
select * from SecondHighest where rn=2

--3.Display each transaction along with the previous transaction amount for the same AccountID using LAG().
select accountid,TransactionReference,Amount,TransactionDate,
LAG(Amount) over(partition by accountid order by transactiondate) as PreviousAmount from Transactions

--5.Display each transaction along with the next transaction amount for the same AccountID using LEAD().
select accountid,TransactionReference,Amount,TransactionDate,
LEAD(Amount) over(partition by accountid order by transactiondate) as NextAmount from Transactions


--7.Find the difference between the current transaction amount and the previous transaction amount for each AccountID.
select accountid,TransactionReference,TransactionDate,Amount-
Lag(Amount) over(partition by accountid order by transactiondate) as Diff from Transactions

--8.Find he running total of transactions for each AccountID and display only transactions where the running total exceeds 10,000.
with runningTotal as (select AccountID,Amount,TransactionReference,
sum(amount) over (partition by accountid order by transactiondate) as rn from Transactions)
select * from runningTotal where rn>10000

--9.Find the highest transaction amount for each AccountID and display all transactions that have that highest amount.
with HightestAmount as (select AccountID,Amount,TransactionReference,
Max(amount) over (partition by accountid) as rn from Transactions)
select * from HightestAmount where Amount=rn

--10.For each AccountID, find the latest transaction and display the TransactionID, AccountID, Amount, and TransactionDate.
with latestTrx as ( select AccountID,Amount,TransactionID,TransactionDate,
ROW_NUMBER() over (partition by accountid order by transactiondate desc) as rn from Transactions)
select * from latestTrx where rn=1

--4.Find transactions where the current transaction amount is greater than the previous transaction amount for the same AccountID.
with Trx as 
(select AccountID,Amount,TransactionID,TransactionDate,
Lag(Amount) over (partition by accountid order by transactiondate) as rn from Transactions)
select * from Trx where Amount>rn

--6.Find the first transaction amount and latest transaction amount for each AccountID and display both on every transaction row.
select AccountID,Amount,TransactionID,TransactionDate,
FIRST_VALUE(Amount) over (partition by accountid order by transactiondate) as rn,
Last_Value(Amount) over (partition by accountid order by transactiondate rows between unbounded preceding and unbounded following ) as rnn
from Transactions

