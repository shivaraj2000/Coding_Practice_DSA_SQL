--Day 9 – Question 1: Previous Transaction Analysis
--Using the Transactions table, find each account's successful transactions and display AccountID, TransactionID, TransactionDate, 
--Amount, and the previous successful transaction's amount as PreviousTransactionAmount. 
--Use LAG() with PARTITION BY AccountID and order by TransactionDate ASC, TransactionID ASC.
--Display transactions from the current month, including today, and sort the final output by AccountID and TransactionDate.
select AccountID,TransactionID,TransactionDate,Amount,
LAG(Amount,1,null) Over(Partition by AccountID order by TransactionDate,TransactionID) as PreviousTransactionAmount
from Transactions  
where transactiondate>=Datefromparts(Year(getdate()),month(getdate()),1)
and transactiondate<dateadd(day,1,cast(getdate() as date)) and Status='Success'
ORDER BY AccountID, TransactionDate, TransactionID;

--Day 9 – Question 2: Running Transaction Balance
--Using the Transactions table, calculate the running total of successful transaction amounts for each account during the current month,
--including today. Display AccountID, TransactionID, TransactionDate, Amount, and RunningTransactionAmount.
--Use SUM() OVER() with PARTITION BY AccountID and ORDER BY TransactionDate ASC, TransactionID ASC. 
--Sort the output by AccountID and TransactionDate.
select AccountID,TransactionID,TransactionDate,Amount,
SUM(amount) 
over(
		PARTITION by accountid 
		order by TransactionDate,TransactionID
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
		) as RunningTransactionAmount
 from Transactions
 where transactiondate>=Datefromparts(Year(getdate()),month(getdate()),1)
and transactiondate<dateadd(day,1,cast(getdate() as date)) and Status='Success'
 ORDER BY AccountID, TransactionDate, TransactionID;
