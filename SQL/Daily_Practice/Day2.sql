--Retrieve each customer's CustomerID, FirstName, total number of transactions and total transaction amount for the current month.
select c.CustomerID,c.FirstName,count(distinct t.transactionid) as TotalNoOfTrx, sum(t.amount) as TotalTrxAmt from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
inner join transactions t on t.accountid=a.accountid
where t.TransactionDate >=DATEFROMPARTS(year(getdate()),MONTH(getdate()),1)
and t.Transactiondate<Dateadd(day,1,cast(getdate() as date))
group by c.CustomerID,c.FirstName
ORDER BY TotalTrxAmt DESC

--Requirement: Find accounts whose total transaction amount exceeds ₹50,000 in the last 30 calendar days.
select a.AccountID,count(distinct t.TransactionID) as TotalTrxCount, sum(t.amount) as TotalTrxAmount from Accounts a
inner join Transactions t on a.AccountID=t.AccountID
where  t.Status='Success' and ( t.TransactionDate>=DATEADD(Day,-29,cast(getdate() as date))
and t.TransactionDate<DATEADD(day,1,cast(getdate() as date)))
group by a.AccountID 
having sum(t.amount)>50000
order by TotalTrxAmount desc