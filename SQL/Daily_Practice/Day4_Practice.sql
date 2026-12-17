--Question 1 – Customer Monthly Transaction Comparison
--Requirement: Find customers whose successful transaction amount in the current month is greater than ₹50,000 
--and whose total transaction count is at least 5.
select c.CustomerID,c.FirstName,count(distinct t.TransactionID) as TotalTrxCount,sum(t.amount) as TotalAmt from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
inner join Transactions t on t.AccountID=a.AccountID
where t.Status='Success' and TransactionDate>=DATEFROMPARTS(Year(getdate()),Month(getdate()),1) and 
TransactionDate<DATEADD(Day,1,cast(getdate() as date))
group by c.CustomerID,c.FirstName having count(distinct t.TransactionID)>=5 and sum(t.amount)>50000
order by sum(t.amount) desc

Select DATEFROMPARTS(Year(getdate()),Month(getdate()),1)
select DATEADD(Day,1,cast(getdate() as date))


--Question 2 – Account Transaction Risk Identification
--Requirement: Find accounts that have at least 3 successful transactions, each greater than ₹10,000, within the last 30 calendar days.
select a.AccountID,count(distinct t.TransactionID) as TotalTrxCount,sum(t.amount) as TotalTrxAmt,avg(t.amount) as AvgTrxAmt from Accounts a
inner join Transactions t on a.AccountID=t.AccountID
where t.Status='Success' and TransactionDate>=DATEADD(day,-30,cast(getdate() as date))
and TransactionDate<DATEADD(day,1,cast(getdate() as date)) and Amount>10000
group by a.AccountID having count(distinct t.TransactionID)>=3 
order by sum(t.amount) desc


select DATEADD(day,-30,cast(getdate() as date))
Select DATEADD(day,1,cast(getdate() as date))
