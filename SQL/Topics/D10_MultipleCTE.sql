-- Q1. Create ActiveCustomers and SavingsAccounts CTEs. Display active customers with their savings account numbers.
with ActiveCustomers as 
(select * from Customers where CustomerStatus='Active'),
SavingsAccounts as 
(Select * from Accounts where AccountType='savings')
select  ac.FirstName,ac.LastName from ActiveCustomers ac 
inner join CustomerAccounts ca on ac.CustomerID=ca.CustomerID
inner join SavingsAccounts s on s.AccountID=ca.AccountID

-- Q2. Create ActiveCustomers and CreditTransactions CTEs. Display active customers with their credit transaction amounts.\
with ActiveCustomer as 
(select * from Customers where CustomerStatus='Active'),
 CreditTransactions as 
(select * from Transactions where DrCr='cr')
select a.FirstName,a.LastName,ct.TransactionReference from ActiveCustomer a 
inner join CustomerAccounts ca on a.customerid=ca.CustomerID
inner join CreditTransactions  ct on ct.AccountID=ca.AccountID

-- Q3. Create SavingsAccounts and HighBalanceAccounts (Balance > 50000). Display account numbers and balances.
with SavingsAccounts as
(select * from Accounts where AccountType='Savings'),
HighBalanceAccounts as 
(select * from SavingsAccounts where Balance>50000)
select AccountNumber,Balance from HighBalanceAccounts 


-- Q4. Create OpenAlerts and ActiveCustomers CTEs. Display active customer names with open alert severity.
with ActiveCustomers as 
(select * from Customers where CustomerStatus='Active'),
OpenAlerts as
(select * from Alerts where Status='Open')
select a.FirstName,a.LastName,al.Severity from ActiveCustomers a
inner join OpenAlerts al on a.CustomerID=al.CustomerID

-- Q5. Create DebitTransactions and SalaryAccounts CTEs. Display salary account numbers with debit transaction amounts.
WIth  DebitTransactions as 
(select * from Transactions where DrCr='dr'),
SalaryAccounts as
(select * from Accounts where AccountType='Salary')
select s.AccountNumber,d.Amount from SalaryAccounts s 
inner join DebitTransactions d on s.AccountID=d.AccountID

-- Q6. Create BlockedCustomers and Alerts CTEs. Display blocked customers with alert status.
with BlockedCustomers as 
(select * from Customers where CustomerStatus='Blocked'),
Alert as
(select * from Alerts)
select a.FirstName,a.LastName,al.Status from BlockedCustomers a
inner join Alert al on a.CustomerID=al.CustomerID


-- Q7. Create HighAmountTransactions (Amount > 50000) and ActiveCustomers CTEs. Display customer names with transaction amounts.
WIth  HighAmountTransactions as 
(select * from Transactions where Amount > 50000),
 ActiveCustomers as 
(select * from Customers where CustomerStatus='Active')
select a.FirstName,a.LastName,h.Amount from ActiveCustomers a 
inner join CustomerAccounts ca on ca.CustomerID=a.CustomerID
inner join HighAmountTransactions h on ca.AccountID=h.AccountID

-- Q8. Create CurrentAccounts and CreditTransactions CTEs. Display current account numbers with credit transaction amounts.
WIth  CreditTransactions as 
(select * from Transactions where DrCr='cr'),
CurrentAccounts as
(select * from Accounts where AccountType='Current')
select ca.AccountNumber,c.Amount from CurrentAccounts ca 
inner join CreditTransactions c on ca.AccountID=c.AccountID

-- Q9. Create ActiveCustomers and CustomerAccounts CTEs. Display active customers with total accounts owned.
with  ActiveCustomers as 
(select * from Customers where CustomerStatus='Active'),
CustomerAccount as 
(select * from CustomerAccounts)
select ac.CustomerID,count(ca.accountid) from ActiveCustomers ac 
inner join CustomerAccount ca on ac.CustomerID=ca.CustomerID
Group by ac.CustomerID

-- Q10. Create SavingsAccounts and Transactions CTEs. Display savings account numbers with total transaction count.
with SavingsAccounts as
(select * from Accounts where AccountType='Savings'),
Transactin as 
(select * from Transactions)
select s.accountnumber,count(t.TransactionID) from SavingsAccounts s 
inner join Transactin t on s.accountid=t.AccountID
group by s.accountnumber

-----------------------------------------------------
-- Q1. Find customers who own the account having the highest balance.
with Customer as 
(select * from Customers),
HighestBalance  as 
(select max(balance) as maxbal from Accounts),
HighBalanceAccount  as
(Select * from Accounts where Balance=(select maxbal from HighestBalance))
select * from Customer c
inner join CustomerAccounts ca on c.customerid=ca.CustomerID
inner join HighBalanceAccount  a on a.accountid=ca.AccountID


-- Q2. Find customers who own the account having the lowest balance.
With LowestBal as 
(select min(Balance) as minbal from Accounts),
LowAccountHolder as 
(select * from Accounts where Balance=(select minbal from LowestBal))
select c.FirstName,c.LastName from Customers c
 inner join CustomerAccounts ca on ca.CustomerID=c.CustomerID
 inner join LowAccountHolder l on ca.Accountid=l.AccountID

-- Q3. Find customers who have transactions greater than the average transaction amount.
With AvgTrxAmount as 
(select AVG(Amount)  as avgamout from Transactions),
TrxGreaterThenAvg as 
(select * from Transactions where Amount > (Select avgamout from AvgTrxAmount))
Select c.FirstName,c.LastName,t.TransactionReference,t.Amount from Customers c 
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join TrxGreaterThenAvg t on ca.AccountID=t.AccountID

-- Q4. Find customers who own accounts whose balance is below the average balance.
With AvgAccBal as 
(select AVG(Balance)  as avgbal from Accounts),
AccBalGreaterThanAVg as 
(select * from Accounts where Balance < (Select avgbal from AvgAccBal))
Select c.FirstName,c.LastName,t.AccountNumber,t.balance from Customers c 
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join AccBalGreaterThanAVg t on ca.AccountID=t.AccountID

-- Q5. Find customers who own Savings accounts having balance greater than 50000.
With SavingsAccount as 
(Select * from Accounts where AccountType='Savings'),
BalGreaterThen50k as 
(Select * from SavingsAccount where Balance>50000)
Select c.FirstName,c.LastName,t.AccountNumber,t.balance from Customers c 
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join BalGreaterThen50k t on ca.AccountID=t.AccountID

-- Q6. Find customers who have generated Open alerts.
With OpenAlerts as 
(Select * from Alerts where Status='Open')
Select c.FirstName,c.LastName,o.AlertID from Customers c 
inner join OpenAlerts o on c.CustomerID=o.CustomerID

-- Q7. Find customers who have Credit transactions greater than 50000.
with CreditTrx as 
(Select * from Transactions where DrCr='Cr'),
TrxGreaterThan50k as
(Select * from CreditTrx where amount>50000)
Select c.FirstName,c.LastName,t.Amount from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join TrxGreaterThan50k t on t.AccountID=ca.AccountID

-- Q8. Find customers who own Salary accounts.
With SalaryAccounts as 
(Select * from Accounts where AccountType='Salary')
Select c.FirstName,c.LastName,s.AccountNumber from Customers c
inner join CustomerAccounts ca on ca.CustomerID=c.CustomerID
inner join SalaryAccounts s on s.AccountID=ca.AccountID

-- Q9. Find customers whose account balance is greater than the average Savings account balance.
With SavingsAccounts as 
(Select * from Accounts where AccountType='Savings'),
AvgSalaryAccount as 
(Select Avg(Balance) as avgBalAmount  from SavingsAccounts),
AccountsGreatetThanAvg as 
(Select * from SavingsAccounts where balance> (Select avgBalAmount from AvgSalaryAccount) )
Select c.FirstName,c.LastName,a.AccountNumber from Customers c 
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join AccountsGreatetThanAvg a on a.AccountID=ca.AccountID


-- Q10. Find customers who own Current accounts with balance less than the average Current account balance.
With CurrentAccounts as 
(Select * from Accounts where AccountType='Current'),
AvgSalaryAccount as 
(Select Avg(Balance) as avgBalAmount  from CurrentAccounts),
AccountLowerThanAvg as 
(Select * from CurrentAccounts where balance<(Select avgBalAmount from AvgSalaryAccount) )
Select c.FirstName,c.LastName,a.AccountNumber from Customers c 
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join AccountLowerThanAvg a on a.AccountID=ca.AccountID

