--Requirement: Find customers who have at least 2 unique active accounts and a combined account balance exceeding ₹1,50,000.
with UniqueCustomerAccount as 
(Select distinct CustomerID,AccountID from CustomerAccounts)
Select c.CustomerID,c.FirstName,count(distinct a.AccountID) as TotalActiveAcc,Sum(a.balance) as TotalBal  from Customers c
inner join UniqueCustomerAccount ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
where a.AccountStatus='Active'
group by c.CustomerID,c.FirstName having count(distinct a.AccountID)>=2 and Sum(a.balance)>150000
order by Sum(a.balance) desc

--Requirement: Find customers who performed at least 4 successful transactions, each exceeding ₹10,000, during the 
--last 7 calendar days, with a combined transaction amount exceeding ₹75,000.
with UniqueCustomerAccount as
(Select distinct CustomerID,AccountID from CustomerAccounts)
Select c.CustomerID,c.FirstName,count(distinct t.TransactionID) as TotalTrx,Sum(t.Amount) as TotalTrxAmt,
Avg(t.Amount) as AvgTrxAmt from Customers c
inner join UniqueCustomerAccount ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
inner join Transactions t on t.AccountID=a.AccountID
where t.Status='Success' and t.TransactionDate>=Dateadd(Day,-6,cast(getdate() as date)) and 
t.TransactionDate<DATEADD(day,1,cast(GETDATE() as date)) and t.Amount>10000
group by c.CustomerID,c.FirstName having count(distinct t.TransactionID)>=4 and  Sum(t.Amount)>75000
order by Sum(t.Amount) desc

 
