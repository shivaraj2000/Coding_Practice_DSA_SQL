--Scaler Function
Create function dbo.GetAccountTotalAmount (@AccountID INT)
RETURNS Decimal(18,2)
As
Begin
		Declare @TotalAmount Decimal(18,2);
		select @TotalAmount=Isnull(Sum(Amount),0) from Transactions 
		where AccountID=@AccountID;
		Return @TotalAmount
End

Select dbo.GetAccountTotalAmount(100)
Select dbo.GetAccountTotalAmount(101)
Select dbo.GetAccountTotalAmount(9999)

--Table Valued Function
--Inline-Table Valued Function (ITVF)
Create Function dbo.GetHighValueTrx (@MINAMOUNT DECIMAL(18,2))
RETURNS TABLE
As Return
(Select TransactionID,AccountID,Amount,TransactionDate,Status from Transactions where Amount>=@MINAMOUNT)

Select * from dbo.GetHighValueTrx(10000)

--Multi Statment TVF
Create Function dbo.GetAccountTransactionClassification_MSTVF
(@AccountID Int)
Returns @Result table (TransactionId int, Amount Decimal(18,2),TransactionCategory nvarchar(20))
as
begin
		Insert into @Result
		Select TransactionID,Amount,'High Value' from Transactions
		where Amount>=50000 and AccountID=@AccountID

		Insert into @Result
		Select TransactionID,Amount,'Normal' from Transactions
		where Amount<50000 and AccountID=@AccountID

		Return
end

