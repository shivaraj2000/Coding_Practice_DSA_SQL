--Performance Testing
--1.Give me 5 test cases for this Stored Procedure: EXEC GetHighValueTransactions @MinAmount = ?
--assume minamount =10k
--1.Verify we are getting all trx >Minamount [User should get all trx >10k]
--2.If it is equal to Min amount then also it should n giuve resukts [User should get all trx =10k]
--3.If it is less than <Min amount it should not give results [User should not get all trx <10k]
--4. if @MinAmount is NULL? [Error handling] and Verify the procedure handles NULL input according to the requirement.
--5. if @MinAmount is a negative value, such as -1000? [Then we need to exception or error handling]

select * from Transactions where Amount=null

Declare @AccountID int
Select AccountStatus from Accounts where AccountID= @AccountID 
update Accounts set AccountStatus='Inactive' where AccountID=@AccountID
Select AccountStatus from Accounts where AccountID= @AccountID 


Declare @CusID int, @FirstName varchar(50),@LastName varchar(50),@CustomerStatus varchar(50)
select CustomerID, FirstName,LastName, CustomerStatus from Customers where CustomerID=@CusID
Exec CreateCustomer @CusID, @FirstName, @LastName,@CustomerStatus
select CustomerID, FirstName,LastName, CustomerStatus from Customers where CustomerID=@CusID

--Assume @CustID= 500 and it is not in DB
Before --> 0 records
After --> 1 Records

--Assume @CustID= 500 and it is already in DB
Before --> 0 records
After --> Shoudl dispaly validation message and record should noy oimgest

--Assume @CustID= 500 and it as per constarint FirstName length is 50, but we given 51 chars
Before --> 0 records
After --> Shoudl dispaly validation message and record should noy oimgest

--We will write Tc accoridg to business scenario's more


SELECT top 1 *
FROM Alerts; 
SELECT top 1 *
FROM Transactions;