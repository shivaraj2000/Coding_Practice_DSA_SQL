-- Q1. Display all customers with their account number, including customers who do not have an account.\
Select c.CustomerID,c.FirstName,c.LastName,a.AccountNumber from Customers c 
left join CustomerAccounts ca on c.CustomerID= ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID

-- Q2. Display all customers with their account type and balance, including customers without an account.
select c.CustomerID,c.FirstName,c.LastName,a.AccountType,a.Balance from Customers c 
left join CustomerAccounts ca on c.CustomerID= ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID

-- Q3. Display all customers along with their transaction amount, including customers who have never made a transaction.
select c.CustomerID,c.FirstName,c.LastName,t.Amount from Customers c 
left join CustomerAccounts ca on c.CustomerID= ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID
left join Transactions t on t.AccountID=ca.AccountID

-- Q4. Display all accounts along with transaction details, including accounts that have no transactions.
select a.AccountNumber,t.Amount,t.Description from Accounts a 
left join Transactions t on t.AccountID=a.AccountID

-- Q5. Display all customers and their alert severity, including customers who have never generated an alert.
select c.CustomerID,c.FirstName,c.LastName,a.Severity from Customers c 
left join Alerts a on c.CustomerID=a.CustomerID

select * from Accounts

-- Q6. Display all accounts and their account holder name, including accounts that are not linked to any customer.
select c.FirstName,c.LastName,a.AccountNumber,* from Accounts a
left join CustomerAccounts ca  on ca.AccountID=a.AccountID
left join Customers c on c.CustomerID=ca.CustomerID

-- Q7. Display all customers and the number of accounts they own, including customers with zero accounts.
select C.CustomerID, Count(a.AccountID) from Customers c 
left join CustomerAccounts ca on c.CustomerID= ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID
group by C.CustomerID

-- Q8. Display all customers who do not have an account.
select * from customers where customerId not in (select C.CustomerID from Customers c 
inner join CustomerAccounts ca on c.CustomerID= ca.CustomerID
inner join Accounts a on ca.AccountID=a.AccountID)


select * from customers  c
left join CustomerAccounts ca on c.CustomerID= ca.CustomerID 
left join Accounts a on ca.AccountID=a.AccountID
where ca.AccountID is null


-- Q9. Display all accounts that have never had a transaction.
select * from Accounts a 
left join Transactions t on t.AccountID=a.AccountID where t.TransactionID is NULL


-- Q10. Display all customers who have never generated an alert.
select * from Customers c 
left join Alerts t on c.CustomerID=t.CustomerID where t.CustomerID is NULL

---------------------------------------------------------------------
-- Q1. Display all customers with their account number. Show NULL if the customer has no account.
select C.FirstName,c.LastName,a.AccountID from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID

-- Q2. Display all customers with their account type. Show NULL if the customer has no account.
select C.FirstName,c.LastName,a.AccountType from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID

-- Q3. Display all customers with their account balance. Customers without an account should still appear.
select C.FirstName,c.LastName,a.Balance from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID

-- Q4. Display all customers and their transaction amount. Customers with no transactions should still appear.
select C.FirstName,c.LastName,a.Balance,t.Amount from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID
left join Transactions t on t.AccountID=a.AccountID

-- Q5. Display all customers and the total number of accounts they own.
select C.CustomerID,COUNT(a.AccountID) from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID
group by C.CustomerID


-- Q6. Display all customers who do not own any account.
select C.FirstName,c.LastName,a.Balance from Customers c
left join CustomerAccounts ca on c.CustomerID = ca.CustomerID
left join Accounts a on ca.AccountID=a.AccountID where a.AccountID is null


-- Q7. Display all accounts that have never had a transaction.
select * from Accounts a
left join Transactions t on a.AccountID=t.AccountID where t.TransactionID is null

-- Q8. Display all customers and their alert severity. Customers without alerts should also appear.
select C.FirstName,c.LastName,a.Severity from Customers c
left join alerts a on c.CustomerID=a.CustomerID 

-- Q9. Display all customers who have never generated an alert.
select C.FirstName,c.LastName,a.Severity from Customers c
left join alerts a on c.CustomerID=a.CustomerID where a.AlertID is null

-- Q10. Display all accounts and the number of transactions for each account.
select a.AccountID,count(t.TransactionID) from Accounts a
left join Transactions t on a.AccountID=t.AccountID 
group by a.AccountID



-- Q11. Display all accounts whose transaction count is zero.
select a.AccountID,count(t.TransactionID) from Accounts a 
left join Transactions t on a.AccountID=t.AccountID
group by a.AccountID
having count(t.TransactionID)<1

-- Q12. Display all customers, account number, and STR report status. Customers without STR reports should also appear.
select c.FirstName,c.LastName,a.AccountNumber,s.Status from Customers c
left join CustomerAccounts ca on c.CustomerID=ca.CustomerID
left join Accounts a on a.AccountID=ca.AccountID
left join Transactions t  on t.AccountID=a.AccountID
left join STRTransactions s on s.TransactionID=t.TransactionID

-- Q13. Display all alerts along with STR report status. Alerts without STR reports should also appear.
select a.AlertID,s.Status from Alerts a
left join STRTransactions s on a.AlertID=s.AlertID 

-- Q14. Display all customers, account number, transaction amount, and alert severity. Show NULL wherever related data does not exist.
select c.FirstName,c.LastName,a.AccountNumber,t.Amount,al.Severity from Customers c
left join CustomerAccounts ca on c.CustomerID=ca.CustomerID
left join Accounts a on a.AccountID=ca.AccountID
left join Transactions t  on t.AccountID=a.AccountID
left join Alerts al on al.AccountID=t.AccountID


-- Q15. Display all customers with the total transaction amount. Customers with no transactions should show a total of 0.
select c.CustomerID,ISNULL(SUM(t.amount),0) from Customers c
left join CustomerAccounts ca on c.CustomerID=ca.CustomerID
left join Accounts a on a.AccountID=ca.AccountID
left join Transactions t  on t.AccountID=a.AccountID
group by  c.CustomerID

-- Q16. Find customers who have an account but have never made a transaction.
select c.CustomerID,a.AccountNumber from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join Accounts a on a.AccountID=ca.AccountID
left join Transactions t on a.AccountID=t.AccountID
where t.TransactionID is null

-- Q17. Find customers who have generated an alert but do not have an STR report.
select c.CustomerID from Customers c
inner join Alerts a on c.CustomerID=a.CustomerID
left join STRTransactions s on s.AlertID=a.AlertID
where s.Status is null

-- Q18. Find accounts that have transactions but are not linked to any customer.
select * from Accounts a
inner join Transactions t on a.AccountID= t.AccountID
left join CustomerAccounts ca on t.AccountID=ca.AccountID
left join Customers c on c.CustomerID = ca.CustomerID
where c.CustomerID is null


-- Q19. Find customers who own more than one account.
select c.FirstName,count(a.accountID) from Customers c
left join CustomerAccounts ca on c.CustomerID=ca.CustomerID
left join Accounts a on a.AccountID=ca.AccountID
group by c.FirstName 
having count(a.accountID)>1

-- Q20. Find customers who do not have an account and have never generated an alert.
SELECT c.CustomerID,c.FirstName,c.LastName FROM Customers c
LEFT JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
LEFT JOIN Alerts a ON c.CustomerID = a.CustomerID
WHERE ca.AccountID IS NULL AND a.AlertID IS NULL;