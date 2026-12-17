--Requirement: Find customers whose combined account balance exceeds ₹1,00,000 and who have at least 2 active accounts.
select c.CustomerID,c.FirstName,count(distinct a.AccountID) as TotalActiveAccs,sum(a.balance) as TotalBalance from Customers c
                                                                                                                       inner join CustomerAccounts ca on ca.CustomerID=c.CustomerID
                                                                                                                       inner join Accounts a on a.AccountID=ca.AccountID
where AccountStatus='Active'
group by c.CustomerID,c.FirstName having count(distinct a.AccountID)>=2 and sum(a.balance)>100000
order by sum(a.balance) desc

--Requirement: Find accounts that performed at least 5 successful transactions, each above ₹5,000, during the last 7 calendar days.
select a.AccountID,count(distinct t.TransactionID) as TotalTrxCount,sum(t.amount) as TotalTrxAmount,avg(t.amount) as TotalAvgAmt from Accounts a
                                                                                                                                          inner join Transactions t  on a.AccountID=t.AccountID
where t.Status='Success' and t.Amount>5000 and
    (t.TransactionDate>=DATEADD(Day,-6,cast(getdate() as date)) and TransactionDate<Dateadd(day,1,cast(getdate() as date)))
group by a.AccountID having count(distinct t.TransactionID)>=5
order by sum(t.amount) desc

