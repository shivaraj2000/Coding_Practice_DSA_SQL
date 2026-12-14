--Requirement: Find customers who performed more than 5 successful transactions with a combined transaction amount
--exceeding ₹25,000 during the current month.
select c.CustomerID,c.FirstName,count(distinct t.TransactionID) as TotalTrxCount,sum(t.amount) as TotalAmt from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
inner join Transactions t on t.AccountID=a.AccountID
where t.Status='Success' and TransactionDate>=DATEFROMPARTS(YEAR(getdate()),MONTH(getdate()),1) and
TransactionDate<DATEADD(Day,1,cast(getdate() as date))
group by c.CustomerID,c.FirstName having sum(t.amount)>25000 and count(distinct t.TransactionID) >5
order by TotalAmt desc



--Requirement: Find accounts that have multiple successful transactions with the same transaction amount on the same calendar date.
select a.AccountID,cast(t.TransactionDate as date) as TrxDate,t.Amount,count(distinct t.TransactionID) as TotalTrxCount from Accounts a
inner join Transactions t on a.AccountID=t.AccountID
where t.Status='Success'
group by a.AccountID,cast(t.TransactionDate as date),Amount
having count(distinct t.TransactionID)>1
order by a.AccountID,cast(t.TransactionDate as date)