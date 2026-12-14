--SQL Q1: Write a query to retrieve every customer's CustomerID, FirstName, total number of unique accounts, 
--and total account balance, including customers without accounts (display 0 instead of NULL), 
--avoiding duplicate account mappings, and sorting by CustomerID.
select c.CustomerID,c.FirstName,count(distinct a.AccountID) as TotalAccounts,
sum(isnull(a.Balance,0)) as TotalBalance from Customers c
left join CustomerAccounts ca on c.CustomerID=ca.CustomerID
left join Accounts a on a.AccountID=ca.AccountID 
group by c.CustomerID,c.FirstName
order by c.CustomerID

select * from Accounts
--Requirement: Find customers whose total transaction amount in the last 30 days exceeds ₹15,000.
select c.CustomerID,sum(t.amount) as TotalTrxAmount from Customers c
inner join CustomerAccounts ca on ca.CustomerID=c.CustomerID
inner join Accounts a on ca.AccountID=a.AccountID
inner join Transactions t on t.AccountID=a.AccountID
--where TransactionDate >= DATEADD (day,-30,GETDATE()) and TransactionDate <=GETDATE()
where TransactionDate >= DATEADD (day,-29,cast(GETDATE() as date)) and TransactionDate < DateAdd(day,1,cast(GETDATE() as date))
group by c.CustomerID having sum(t.amount)>15000


SELECT
    @@SERVERNAME AS ServerName,
    DB_NAME() AS DatabaseName,
    SUSER_SNAME() AS LoginName;
