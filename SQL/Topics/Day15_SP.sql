--1 Get Trx Detisl for Particular Account
create procedure GetAccountTransactions
@AccountID Int
AS
BEGIN
	select TransactionID,TransactionReference,Amount,TransactionDate from Transactions where AccountID=@AccountID
END;

Exec GetAccountTransactions @AccountID=100

--2.Create a Stored Procedure named GetTransactionsByAccountAndAmount that accepts @AccountID and @MinAmount as input parameters 
--and returns transactions for that AccountID where Amount is greater than or equal to the minimum amount.
create procedure GetTransactionsByAccountAndAmount
@AccountID Int,
@MinAmount decimal(18,2)
As
Begin
select TransactionID,TransactionReference,Amount,TransactionDate from Transactions where AccountID=@AccountID and Amount>=@MinAmount
End
Exec GetTransactionsByAccountAndAmount @AccountID=100,@MinAmount=10

--3.Create a Stored Procedure named CheckAccountBalance that accepts @AccountID, retrieves the account Balance, and prints High Balance 
--if Balance is greater than or equal to 100000, otherwise prints Normal Balance.
create procedure CheckAccountBalance
@AccountID int
as
begin
declare @Balance decimal(18,2)
select @Balance= balance from Accounts where AccountID=@AccountID

IF @Balance>100000
	print 'High Balance'
else
	print 'Normal Balance'
end

Exec CheckAccountBalance @AccountID=9

--4.Create a Stored Procedure GetCustomerTransactionCount that accepts @CustomerID as input and returns the transaction count
--through an @TransactionCount OUTPUT parameter.
create procedure GetCustomerTransactionCount
@customerid int,
@TransactionCount int OUTPUT
as
begin
		select @TransactionCount=COUNT(t.TransactionReference) from Customers c
		inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
		inner join Transactions t on t.AccountID=ca.AccountID where c.CustomerID=@customerid
end

Declare @resultcount int
Exec GetCustomerTransactionCount @customerid=1,@TransactionCount=@resultcount output
select @resultcount as countofTrx

--5.Create a Stored Procedure GetHighValueTransactionCount that accepts @AccountID and @MinAmount as inputs and returns the number of transactions
--above @MinAmount through an @TransactionCount OUTPUT parameter.
create procedure GetHighValueTransactionCount
@AccountID int,
@MinAmount  decimal (18,2),
@TransactionCount int output
as
begin
		select @TransactionCount =count(TransactionID) from Transactions where AccountID=@AccountID and Amount>@MinAmount
end

Declare @Result int
Exec GetHighValueTransactionCount @AccountID=95, @MinAmount=10, @TransactionCount=@Result output
select @Result as TrxCount

--6.Create a Stored Procedure GetAccountStatus that accepts @AccountID as input and returns 1 if the account balance is ≥ 100000,
--otherwise returns 0 through an @IsHighBalance OUTPUT parameter.
create procedure GetAccountStatus
@AccountID int,
@IsHighBalance bit output
as
begin 
		If exists(select 1 from Accounts where AccountID=@AccountID and Balance>=100000)
		begin 
			set @IsHighBalance=1
		end
		else
			begin
				set @IsHighBalance=0
		end
end

Declare @Result bit
Exec GetAccountStatus @AccountID=95, @IsHighBalance=@Result output
select @Result as IsHighBal

--7.Create a Stored Procedure GetAccountRiskStatus that accepts @AccountID and returns High Risk if the account has any transaction with Amount >=50000,
--otherwise returns Normal Risk through an @RiskStatus OUTPUT parameter.
create procedure GetAccountRiskStatus
@AccountID int,
@RiskStatus varchar(20) output
as 
begin 
	if exists(
		select 1 from Accounts a
		inner join Transactions t on a.AccountID=t.AccountID
		where t.AccountID=@AccountID and Amount>=50000)
		begin
			set @RiskStatus='High Risk'
		end
	else
		begin 
			set @RiskStatus='Normal'
		end
end

declare @result varchar(20)
exec GetAccountRiskStatus @AccountID=90,@RiskStatus=@result output
select @result as riskStatus

--8Create a Stored Procedure GetCustomerTotalAmount that accepts @CustomerID and returns the customer's total transaction amount
--through an @TotalAmount OUTPUT parameter.
create procedure GetCustomerTotalAmount 
@CustomerID int,
@TotalAmount decimal(18,2) output
as 
begin
	select @TotalAmount=isnull(sum(t.amount),0) from Customers c
	inner join CustomerAccounts ca on c.CustomerID=ca.CustomerID
	inner join Transactions t on t.AccountID=ca.AccountID where c.CustomerID=@CustomerID
end

declare @result decimal(18,2)
exec GetCustomerTotalAmount @CustomerID=100,@TotalAmount=@result output
select @result as totalAmout

--9.Return
CREATE PROCEDURE CheckAccount
    @AccountID INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Accounts WHERE AccountID = @AccountID)
        RETURN 1;
    ELSE
        RETURN 0;
END;

DECLARE @Result INT;

EXEC @Result = CheckAccount @AccountID = 100;

SELECT @Result AS Status;

--Create a Stored Procedure UpdateAccountStatus that accepts @AccountID and @Status, updates the account status, and returns 1
--for successful update and 0 if the account does not exist.
create procedure UpdateAccountStatus
@AccountID int,
@Status varchar(20)
as 
begin
		IF Exists(select 1 from accounts where AccountID=@AccountID)
			begin
				update Accounts set AccountStatus=@Status where AccountID=@AccountID
				Return 1;
			end
		else
			Return 0;
end

declare @Result int
exec @Result=UpdateAccountStatus @AccountID=100,@Status='Inactive'
select @Result as res


--Create a Stored Procedure DeleteAccount that accepts @AccountID, deletes the account if it exists, 
--and returns 1 if deleted and 0 if the account does not exist.
create procedure DeleteAccount
@AccountID int
as
begin 
		If Exists(select 1 from Accounts where AccountID=@AccountID)
			begin
				delete from Accounts where AccountID=@AccountID
				return 1
			end
		else
			begin
				return 0
			end
end

declare @Result int
exec @Result=DeleteAccount @AccountID=100
select @Result as res