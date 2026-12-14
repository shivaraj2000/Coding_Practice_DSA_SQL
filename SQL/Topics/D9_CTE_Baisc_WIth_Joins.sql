with ActiveCustomer as 
(select * from customers where CustomerStatus='Active' and CustomerID between 1 and 10)
select * from ActiveCustomer

--CTE
-- Q1. Create a CTE named ActiveCustomers that returns all Active customers and display them.
with ActiveCustomers as 
(select * from customers where CustomerStatus='Active')
select * from ActiveCustomers

-- Q2. Create a CTE named SavingsAccounts that returns all Savings accounts and display them.
with SavingsAccounts as 
(Select * from Accounts where AccountType='Savings')
select * from SavingsAccounts

-- Q3. Create a CTE named CreditTransactions that returns all Credit transactions and display them.
with CreditTransactions as 
(select * from Transactions where drcr='cr')
select * from CreditTransactions

-- Q4. Create a CTE named OpenAlerts that returns all Open alerts and display them.
With OpenAlerts as 
(Select * from Alerts where Status='Open')
select * from OpenAlerts

-- Q5. Create a CTE named HighBalanceAccounts that returns accounts with balance greater than 50000 and display them.
with HighBalanceAccounts as 
(Select * from Accounts where Balance>50000)
select * from HighBalanceAccounts

-- Q6. Create a CTE named BlockedCustomers that returns all blocked customers.
with BlockedCustomers as 
(Select * from Customers where CustomerStatus='Blocked')
select * from BlockedCustomers

-- Q7. Create a CTE named DebitTransactions that returns all Debit transactions.
with DebitTransactions as 
(select * from Transactions where drcr='dr')
select * from DebitTransactions


-- Q8. Create a CTE named ClosedAlerts that returns all Closed alerts.
With ClosedAlerts as 
(Select * from Alerts where Status='Closed')
select * from ClosedAlerts

-- Q9. Create a CTE named SalaryAccounts that returns all Salary accounts.
with SalaryAccounts as 
(Select * from Accounts where AccountType='Salary')
select * from SalaryAccounts

-- Q10. Create a CTE named HighAmountTransactions that returns transactions greater than 50000.
with HighAmountTransactions as 
(select * from Transactions where Amount>50000)
select * from HighAmountTransactions

-------------------------------------------------------------------------------------------------------------------

-- Q1. Create a CTE named ActiveCustomers and display their account numbers.
with ActiveCustomers as
(select * from Customers where CustomerStatus='Active')
select a.firstName,a.LastNAme,ac.AccountNumber,* from ActiveCustomers a
inner join CustomerAccounts ca on a.customerid=ca.CustomerID
inner join Accounts ac on ac.AccountID=ca.AccountID

-- Q2. Create a CTE named SavingsAccounts and display the customer names who own them.
with SavingsAccounts as
(select * from Accounts where AccountType='Savings')
select c.FirstName,c.LastName,* from SavingsAccounts sa 
inner join CustomerAccounts ca on ca.AccountID=sa.AccountID
inner join Customers c on c.CustomerID=ca.CustomerID

-- Q3. Create a CTE named CreditTransactions and display customer names with transaction amounts.
with CreditTransactions as
(select * from Transactions where DrCr='CR')
select c.Amount,ct.FirstName,ct.LastName,* from CreditTransactions c
inner join Accounts a on c.AccountID=a.AccountID
inner join CustomerAccounts ca on ca.AccountID=a.AccountID
inner join Customers ct on ct.CustomerID=ca.CustomerID


-- Q4. Create a CTE named OpenAlerts and display customer names with alert severity.
with OpenAlerts as 
(select * from alerts where Status='Open')
select c.FirstName,c.LastName,o.Severity,* from OpenAlerts o
inner join Customers c on o.CustomerID=c.CustomerID

-- Q5. Create a CTE named HighBalanceAccounts (Balance > 50000) and display customer names with account balances.
with HighBalanceAccounts as 
(select * from Accounts where Balance>50000)
select c.FirstName,c.LastName,h.Balance,* from HighBalanceAccounts h
inner join CustomerAccounts ca on ca.AccountID=h.AccountID
inner join Customers c on c.CustomerID=ca.CustomerID

-- Q6. Create a CTE named BlockedCustomers and display all their alerts.
with BlockedCustomers as
(select * from Customers where CustomerStatus='Blocked')
select a.AlertID,* from BlockedCustomers b
inner join Alerts a on b.CustomerID=a.CustomerID

-- Q7. Create a CTE named SalaryAccounts and display all transactions for those accounts.
with SalaryAccounts as 
(select * from Accounts where AccountType='Salary')
select t.TransactionID,s.AccountNumber,* from SalaryAccounts s
inner join Transactions t on s.AccountID=t.AccountID

-- Q8. Create a CTE named DebitTransactions and display account numbers with transaction amounts.
with DebitTransactions as
(select * from Transactions where DrCr='DR')
select a.AccountNumber,d.Amount,* from DebitTransactions d 
inner join Accounts a on a.AccountID=d.AccountID

-- Q9. Create a CTE named ActiveCustomers and display the total number of accounts owned by each active customer.
with ActiveCustomers as 
(select * from Customers where CustomerStatus='Active')
select a.CustomerID,Count(ac.AccountID) from ActiveCustomers a
inner join CustomerAccounts ca on ca.CustomerID=a.CustomerID
inner join Accounts ac on ac.accountid=ca.AccountID
Group By a.CustomerID

-- Q10. Create a CTE named HighAmountTransactions (Amount > 50000) and display customer names with transaction amounts.
with HighAmountTransactions as 
(select * from Transactions where Amount>50000)
select c.FirstName,c.LastName,h.amount,* from HighAmountTransactions h 
inner join Accounts a on a.AccountID=h.AccountID
inner join CustomerAccounts ca on ca.AccountID=a.AccountID
inner join Customers c on c.CustomerID=ca.CustomerID