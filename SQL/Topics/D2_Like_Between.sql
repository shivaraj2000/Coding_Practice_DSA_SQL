--Question 1 Display all columns from the Customers table.
select * from Customers

--Question 2 Display only: CustomerNumber FirstName LastName
select CustomerNumber,FirstName,LastName from Customers

--Question 3 Display the first 10 customers.
select top 10 * from Customers

--Question 4 Display the first 5 account numbers from the Accounts table. Only show: AccountNumber Balance
select top  5 AccountNumber,Balance from Accounts

--Question 5 Display all unique customer statuses.
select distinct customerstatus from Customers

--Question 6 :  Display the top 15 customers. Show only: CustomerNumber FirstName PhoneNumber
select top 15 CustomerNumber,FirstName,PhoneNumber from Customers

--Question 7 Display all columns from the Accounts table. Sort the records by Balance in ascending order.
select * from Accounts order by Balance

--Question 8 Display all columns from the Accounts table. Sort the records by Balance in descending order.
select * from Accounts order by Balance desc

--Question 9 Display:FirstName LastName CustomerStatus Sort by FirstName alphabetically.
select FirstName,LastName,CustomerStatus from Customers order by FirstName

--Question 10 Display the top 20 transactions. Show only:TransactionReference Amount DrCr Sort the results by Amount from highest to lowest.
select top 20 TransactionReference,Amount,DrCr from Transactions order by Amount desc

--Question 1 Display all customers whose status is Active
select * from Customers where CustomerStatus='Active'

--Question 2 Display all accounts whose balance is greater than 70000
Select * from Accounts where Balance>70000

--Question 3 Display all transactions whose amount is less than 10000
select * from Transactions where Amount<10000

--Question 4 Display all customers whose status is not Active
select * from Customers where CustomerStatus<>'Active'

--Question 5 Display: AccountNumber Balance where the balance is greater than or equal to 90000
select AccountNumber,Balance from Accounts where Balance>=90000

--2nd max amount
select top 1 * from Transactions where amount not in (
select max(amount) from Transactions ) order by Amount desc

Select amount from (
select Amount, DENSE_RANK() over (order by amount desc) as rnk from Transactions) as ranked
where rnk=2

--Question 6 Display all accounts where: Balance > 60000 AccountStatus = 'Active'
select * from Accounts where Balance > 60000 and AccountStatus = 'Active'

--Question 7 Display all customers where: Gender = 'Male' CustomerStatus = 'Active'
select * from Customers where Gender = 'Male' and CustomerStatus = 'Active'

--Display all accounts where: AccountType = 'Savings' OR AccountType = 'Current'
select * from Accounts where AccountType = 'Savings' OR AccountType = 'Current'

--Display all transactions where: Amount > 15000 AND DrCr = 'CR'
select * from Transactions where Amount > 15000 AND DrCr = 'CR'

--Display all alerts where: Severity = 'Critical' OR Severity = 'High' Sort by AlertDate descending.
select * from alerts where Severity = 'Critical' OR Severity = 'High' order by AlertDate desc