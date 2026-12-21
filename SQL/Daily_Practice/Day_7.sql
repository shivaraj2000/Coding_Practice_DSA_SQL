--Find customers who have at least 3 active accounts, a combined account balance exceeding ₹2,00,000, 
--at least 5 successful transactions during the current month, and a total successful transaction amount exceeding ₹50,000; 
--display CustomerID, FirstName, TotalActiveAccounts, TotalBalance, TotalTransactions, and TotalTransactionAmount, 
--sorted by TotalTransactionAmount in descending order.

with CustomerAccSummary as 
(Select c.CustomerID,c.FirstName,count(distinct a.AccountID) as TotalActiveAccounts,Sum(a.balance) as TotalBalance
from Customers c 
inner join customeraccounts ca on c.customerid=ca.customerid
inner join accounts a on a.accountid=ca.accountid 
where  a.AccountStatus='Active'
group by c.CustomerID,c.FirstName),
 CustomerTrxSummary as 
(Select c.CustomerID,c.FirstName,count(distinct t.TransactionID) as TotalTrxCounts,Sum(t.Amount) as TotalTrxAmount
from Customers c 
inner join customeraccounts ca on c.customerid=ca.customerid
inner join accounts a on a.accountid=ca.accountid 
inner join Transactions t on t.AccountID=a.AccountID 
where  a.AccountStatus='Active' AND t.Status = 'Success'  
AND t.TransactionDate >= DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 1)
AND t.TransactionDate < DATEADD(DAY, 1, CAST(GETDATE() AS DATE))
group by c.CustomerID,c.FirstName)

select ca.CustomerID,ca.FirstName,ca.TotalActiveAccounts,ca.TotalBalance,ct.TotalTrxCounts,ct.TotalTrxAmount
from CustomerAccSummary ca
inner join CustomerTrxSummary ct on ca.CustomerID=ct.CustomerID
where ca.TotalActiveAccounts>=3 and ca.TotalBalance>200000 and ct.TotalTrxCounts > 5
  and ct.TotalTrxAmount > 50000 
order by ct.TotalTrxAmount desc

--Find accounts with at least 5 successful transactions, each exceeding ₹5,000, during the last 30 calendar days (including today),
--where the total transaction amount exceeds ₹1,00,000 and the average transaction amount exceeds ₹15,000; display AccountID,
--TotalTransactions, TotalTransactionAmount, AverageTransactionAmount, and MaximumTransactionAmount, sorted by TotalTransactionAmount
--in descending order.
select a.AccountID,count(distinct t.TransactionId) as TotalTransactions ,Sum(T.amount) as TotalTrxAmt,
Avg(T.amount) as AvgTrxAmount, Max(t.amount) as MaximumTransactionAmount  from Accounts a
inner join Transactions t on a.AccountID=t.AccountID
where t.Status='Success' and t.Amount>5000 and t.TransactionDate>=DATEADD(Day,-29,cast(getdate() as date)) 
and t.TransactionDate<DATEADD(Day,1,cast(getdate() as date)) 
group by a.AccountID
having Sum(T.amount) >100000 and Avg(T.amount)> 15000 and count(distinct t.TransactionId)>=5
order by TotalTrxAmt desc

