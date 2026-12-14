--Aggregate Functions
--Find the total number of customers.
select count(*) from Customers

--Find the total balance of all accounts.
select sum(balance) from Accounts

--Find the average transaction amount.
select avg(amount) from Transactions

--Find the highest account balance.
select max(balance) from Accounts

--Find the lowest transaction amount.
select min(amount) from Transactions

--How many Active customers are there?
select count(*) from Customers where CustomerStatus='Active'

--Find the total balance of Savings accounts.
select sum(balance) from Accounts where AccountType='Savings'

--Find the highest Credit (CR) transaction amount.
select max(amount) from Transactions where DrCr='CR'

--Find the average balance of Active accounts.
select avg(balance) from Accounts where AccountStatus='Active'


--Find the minimum transaction amount where DrCr = 'DR'.
select min(amount) from Transactions where DrCr='DR'

--Group BY
--Count the number of customers for each CustomerStatus.
select CustomerStatus,Count(*) as Count from customers  group by CustomerStatus

--Find the total balance for each AccountType.
select AccountType,sum(balance) from Accounts group by AccountType

--Find the average balance for each AccountStatus.
select AccountStatus,avg(balance) from Accounts group by AccountStatus

--Find the maximum transaction amount for each DrCr.
select DrCr,Max(amount) from Transactions group by DrCr

--Find the minimum transaction amount for each DrCr.
select DrCr,Min(amount) from Transactions group by DrCr

--How many transactions exist for each DrCr?
select DrCr,Count(*) from Transactions group by DrCr

--Find the total transaction amount for each DrCr.
select DrCr,sum(Amount) from Transactions group by DrCr

--How many accounts exist for each AccountStatus?
select AccountStatus,count(*) from Accounts group by AccountStatus

--Find the highest balance for each AccountType.
select AccountType,max(balance) from Accounts group by AccountType

--Find the average transaction amount for each DrCr.
select DrCr,avg(amount) from Transactions group by DrCr

------------------------------------------------------------------------------
--Find customer statuses having more than 10 customers.
select CustomerStatus,count(*) from customers
group by CustomerStatus
having count(*)>10

--Find account types whose total balance is greater than 500000.
select AccountType,sum(Balance) from Accounts
group by AccountType
having sum(Balance)>500000

--Find DrCr types whose average transaction amount is greater than 20000.
select DrCr,avg(amount) from Transactions
group by DrCr
having Avg(amount)>20000

--Find account statuses whose minimum balance is greater than 1000.
select AccountStatus,Min(Balance) from Accounts
group by AccountStatus
having Min(Balance) >1000

--Find DrCr types having more than 50 transactions.
select DrCr,count(*) from Transactions
group by DrCr
having count(*)>50

--Find account types whose average balance is greater than 75000.
select AccountType,avg(balance) from Accounts
group by AccountType
having avg(balance)>75000

--Find customer statuses whose total number of customers is greater than 20.
select CustomerStatus,count(*) from Customers
group by CustomerStatus
having count(*)>20

--Find DrCr types whose total transaction amount is greater than 1000000.
select drcr,sum(amount) from Transactions 
group by drcr
having sum(amount)>1000000

--Find account statuses whose maximum balance is greater than 200000.
select AccountStatus,max(balance) from Accounts
group by AccountStatus
having max(balance)>200000

--Find transaction types whose minimum transaction amount is greater than 500.
select DrCr,min(amount) from Transactions 
group by DrCr
having min(amount)>500
 
