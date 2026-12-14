-- Q1. Display the customer name and account number.
select CONCAT(c.FirstName, ' ',c.LastName) as Name, a.AccountNumber from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID

-- Q2. Display the customer name, account type, and account balance.
select CONCAT(c.FirstName, ' ',c.LastName) as Name, a.AccountType,a.Balance from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID

-- Q3. Display the customer name, account number, account type, and account balance.
select CONCAT(c.FirstName, ' ',c.LastName) as Name,a.AccountNumber, a.AccountType,a.Balance from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID

-- Q4. Display the account number, transaction amount, and transaction type (DrCr).
select a.AccountNumber, t.Amount,t.DrCr from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID


-- Q5. Display the customer name, account number, and transaction amount.
select CONCAT(c.FirstName, ' ',c.LastName) as Name,a.AccountNumber, t.Amount from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID

-- Q6. Display the customer name, account type, transaction amount, and transaction date.
select CONCAT(c.FirstName, ' ',c.LastName) as Name,a.AccountType, t.Amount,t.TransactionDate from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID

-- Q7. Display all Savings account customers with their account balance.
select c.*,a.Balance as AccountBalance from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID where a.AccountType='Savings'

-- Q8. Display all Current account customers with their account number and balance.
select c.*,a.AccountNumber,a.Balance as AccountBalance from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID where a.AccountType='Current'


-- Q9. Display all Credit (CR) transactions along with the customer name.
select t.*,CONCAT(c.FirstName, ' ',c.LastName) as CustomerName from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID where t.DrCr='CR'

-- Q10. Display all Debit (DR) transactions along with the customer name and account number.
select t.*,CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountNumber from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID where t.DrCr='DR'

-- Q11. Display the customer name, account number, transaction amount, and transaction date where the transaction amount is greater than 50000.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountNumber,t.Amount,t.TransactionDate from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID where t.Amount>50000

-- Q12. Display the customer name, account type, and balance for all Active accounts.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountType,a.Balance from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID where a.AccountStatus='Active'


-- Q13. Display the customer name, transaction amount, and DrCr ordered by transaction amount in descending order.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,t.Amount,t.DrCr from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
order by t.Amount desc

-- Q14. Display the customer name and total number of transactions.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,count(t.TransactionID) as TotalNoOfTrx from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
group by c.FirstName,c.LastName


-- Q15. Display the customer name and total transaction amount.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,sum(t.Amount) as totalTrxAmount from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
group by c.FirstName,c.LastName

-- Q16. Display customer name, account number, balance, and alert severity.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountNumber,a.Balance, al.Severity from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
inner join alerts  al on al.customerid=c.CustomerID




-- Q17. Display customer name, account number, transaction amount, and STR report status.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountNumber,t.Amount, s.Status from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
inner join alerts  al on al.customerid=c.CustomerID
inner join STRTransactions s on s.AlertID=al.AlertID
select * from STRTransactions

-- Q18. Display customer name, account type, balance, transaction amount, alert severity, and STR report status.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,a.AccountType,a.Balance,t.Amount, al.Severity,s.Status from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
inner join alerts  al on al.customerid=c.CustomerID
inner join STRTransactions s on s.AlertID=al.AlertID

-- Q19. Display all customers who have generated an alert.
select C.* from Customers c
inner join alerts  al on al.customerid=c.CustomerID


-- Q20. Display the customer who has the highest transaction amount.
select CONCAT(c.FirstName, ' ',c.LastName) as CustomerName,(t.amount) from Customers c
inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
inner join accounts a on a.AccountID=ca.AccountID
inner join Transactions t on a.AccountID=t.AccountID 
where t.Amount=(
select max(amount) from Transactions)

