
--Q1.Display all transactions with the first transaction amount for each account.
select TransactionID,TransactionDate,Amount,
FIRST_VALUE(Amount) over (partition by accountid order by transactiondate) as FA 
from Transactions

--Q2.Display all transactions with the last transaction amount for each account.
select TransactionID,Amount,TransactionDate,
LAST_VALUE(Amount) over 
(partition by accountid order by transactiondate Rows between unbounded preceding and unbounded following)
from Transactions

--Q3.Display each transaction amount and the difference between the current amount and the first transaction amount of that account.
with TrxDiff as (
select TransactionID,Amount,TransactionDate,
FIRST_VALUE(Amount) over (partition by accountid order by transactiondate) as FA 
from Transactions)
select TransactionID,(Amount-FA) as DiffBetweenFandLTrx  from TrxDiff

--Q4.Display each transaction amount and the difference between the current amount and the last transaction amount of that account.
with TrxDiff as (
select TransactionID,Amount,TransactionDate,
Last_Value(Amount) over (partition by accountid order by transactiondate rows between unbounded preceding and unbounded following) as FA 
from Transactions)
select TransactionID,(Amount-FA) as DiffBetweenFandLTrx  from TrxDiff


--Q5.Display the first and latest transaction amount for every transaction within each account.
select TransactionID,Amount,TransactionDate,
FIRST_VALUE(Amount) over (partition by accountid order by transactiondate) as FA,
Last_Value(Amount) over (partition by accountid order by transactiondate rows between unbounded preceding and unbounded following) as PA
from Transactions