use [BankingDB]
--Right join
-- Q1. Display all customer-account mappings, including mappings that do not have a matching customer.
select * from customers c
right join customeraccounts ca on c.customerid=ca.customerid

-- Q2. Display all transactions with their account number, including transactions that are not linked to any account.
select * from customeraccounts c 
right join Transactions t on c.AccountID=t.AccountID

-- Q3. Display all STR reports with their transaction reference, including STR reports without matching transactions.
select * from  Transactions t 
right join STRTransactions s on t.TransactionID=s.TransactionID 

-- Q4. Display all alerts with customer names, including alerts that do not have a matching customer.
select c.FirstName,c.LastName,a.AlertID from Customers c
right join Alerts a on c.CustomerID=a.CustomerID

-- Q5. Display all customer-account mappings that do not have a matching customer.
select * from customers c
right join customeraccounts ca on c.customerid=ca.customerid
where c.CustomerID is null

-- Q6. Display all transactions that do not belong to any account.
select * from Accounts a 
right join Transactions t on a.AccountID=t.AccountID 
where a.AccountID is null

-- Q7. Display all STR reports that do not have a matching transaction.
SELECT * FROM Transactions t
RIGHT JOIN STRTransactions s
ON t.TransactionID = s.TransactionID
WHERE t.TransactionID IS NULL;

-- Q8. Display all alerts that are not linked to any customer.
select * from Customers c
right join Alerts a on c.CustomerID=a.CustomerID
where c.CustomerID is null

-- Q9. Display all transactions with account number and customer name, including orphan transactions.
SELECT t.TransactionReference,a.AccountNumber,c.FirstName,c.LastName FROM Customers c
RIGHT JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
RIGHT JOIN Accounts a ON ca.AccountID = a.AccountID
RIGHT JOIN Transactions t ON a.AccountID = t.AccountID;

-- Q10. Display all STR reports with customer name, account number, and transaction amount, including STR reports that are not linked to any customer.
select * from Customers c
RIGHT JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
RIGHT JOIN Accounts a ON ca.AccountID = a.AccountID
RIGHT JOIN Transactions t ON a.AccountID = t.AccountID
right join STRTransactions s on t.TransactionID=s.TransactionID


--Full outer join 
-- Q1. Display all customers and customer-account mappings, including customers without accounts and mappings without customers.
select * from Customers c
FULL OUTER JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
FULL OUTER JOIN Accounts a ON ca.AccountID = a.AccountID

-- Q2. Display all accounts and transactions, including accounts without transactions and transactions without accounts.
select * from Transactions t
full outer join Accounts a on t.AccountID=a.AccountID 

-- Q3. Display all alerts and STR reports, including alerts without STR reports and STR reports without alerts.
select * from Alerts a
full outer join STRTransactions s on s.AlertID=a.AlertID

-- Q4. Display all customers, account numbers, and transaction amounts. Show NULL wherever matching data does not exist.
select * from Customers c
full outer JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
full outer JOIN Accounts a ON ca.AccountID = a.AccountID
full outer JOIN Transactions t ON a.AccountID = t.AccountID

-- Q5. Display customer name, account number, transaction amount, alert severity, and STR report status. Include every record from both sides wherever applicable.
select * from Customers c
full outer JOIN CustomerAccounts ca ON c.CustomerID = ca.CustomerID
full outer JOIN Accounts a ON ca.AccountID = a.AccountID
full outer JOIN Transactions t ON a.AccountID = t.AccountID
full outer join STRTransactions s on s.TransactionID=t.TransactionID
full outer join alerts al on al.AlertID=s.AlertID