--Question 1 Display all accounts where AccountType is Savings Salary
select * from accounts where accounttype in ('Savings','Salary')

--Question 2 Display all accounts whose balance is between 60000 90000
select * from Accounts where Balance between 60000 and 90000

--Question 3 Display all customers whose first name starts with FirstName1
select * from Customers where FirstName like 'FirstName1%'

--Display all customers whose email contains gmail
select * from Customers where Email like '%gmail%'

--Display all transaction references that start with TXN0000
select * from Transactions where TransactionReference like 'TXN0000%'

----------------------------------------------------------------------

--Display all customers whose status is Active or Blocked using IN.
Select * from Customers where CustomerStatus in ('Active','Blocked')

--Display all transactions whose amount is between 10,000 and 50,000.
select * from Transactions where Amount between 10000 and 50000

--Display all accounts whose type is Savings, Current, or Salary
select * from Accounts where AccountType in ('Savings','Current','Salary')

--Display all customers whose email ends with .com.
select * from Customers where Email like '%.com'

--Display all transaction references that contain 005 anywhere.
select * from Transactions where TransactionReference like '%005%'

--Display all customers whose first name ends with a.
select * from Customers where FirstName like '%a'

--Display all accounts whose balance is not between 20,000 and 50,000.
select * from Accounts where Balance not between 20000 and 50000


--Display all customers whose first name starts with S and ends with a.
select * from Customers where FirstName like 'S%a'



