SELECT TransactionID,AccountID,Amount,LAG(Amount) OVER
    (PARTITION BY TransactionDate ORDER BY TransactionDate ) AS PreviousAmount
FROM Transactions;


------
--Q1.Display all transactions with their previous transaction amount using LAG().
select TransactionID,Amount,AccountID,
Lag(amount) over (order by transactiondate) 
from Transactions

--Q2.Display all transactions with their next transaction amount using LEAD().
select TransactionID,Amount,AccountID,
lead(amount) over (order by transactiondate) 
from Transactions

--Q3.Display transactions with the previous amount for each AccountID.
select AccountID,TransactionID,TransactionDate,Amount,
LAG(Amount) over (partition by accountid order by transactiondate) 
from Transactions
--Q4.Display transactions with the next amount for each AccountID.

select AccountID,TransactionID,TransactionDate,Amount,
Lead(Amount) over (partition by accountid order by transactiondate) 
from Transactions

--Q5.Display each transaction's amount and the difference between the current amount and the previous transaction amount.
select AccountID,TransactionID,amount,TransactionDate,
Lag(Amount) over (order by transactiondate)
,(Amount -Lag(Amount) over (order by transactiondate) )
from Transactions

--Q6.Display each transaction's amount and the difference between the next transaction amount and the current amount.
select AccountID,TransactionID,amount,TransactionDate,
Lead(Amount) over (order by transactiondate)
,(Lead(Amount) over (order by transactiondate) -amount)
from Transactions

--Q7.Display the previous transaction date for each account.
select TransactionID,TransactionDate,Amount,
Lag(TransactionDate) over (partition by accountid order by transactiondate)
from Transactions

--Q8.Display the next transaction date for each account.
select TransactionID,TransactionDate,Amount,
Lead(TransactionDate) over (partition by accountid order by transactiondate)
from Transactions

--Q9.Find transactions where the current amount is greater than the previous transaction amount for the same account.
with Trx as (
select TransactionID,TransactionDate,Amount,
Lag(Amount) over (partition by accountid order by transactiondate) as PA
 from Transactions)
 select * from Trx where amount>PA


--Q10.Find the latest transaction for each account, and also display the amount of the transaction immediately before it.
with Trxx as (select TransactionID,TransactionDate,amount,
Row_Number() over (partition by accountid order by transactiondate desc) as RN,
Lag(Amount) over (partition by accountid order by transactiondate) as PA
 from Transactions)
 select * from Trxx where RN>1