--Try Catch

--1.Create a Stored Procedure TestErrorHandling that performs 10 / 0 inside a TRY block and, if an error occurs, 
--returns the ERROR_NUMBER() and ERROR_MESSAGE() from the CATCH block.
create procedure TestErrorHandling
as
begin
      begin try
			select 10/0 as result;
	  end try
	  begin catch 
			select ERROR_MESSAGE() as errorMsg,
				   ERROR_LINE() as errorLine,
				   ERROR_NUMBER() as errorNumber,
				   ERROR_PROCEDURE() as errorProcedure
	  end catch
			
end

Exec TestErrorHandling


--2.One-liner question: Create a transaction that updates AccountID 100 by reducing its Balance by 1000,
--and commit the change if the update succeeds.
BEGIN Try
		Begin transaction;
		update Accounts set Balance=Balance-1000 where AccountID=100
		commit transaction
End Try
BEGIN CATCH
		IF @@TRANCOUNT>0
			ROLLBACK Transaction
			Select ERROR_MESSAGE() as errormessgae,
				   ERROR_LINE() as errorLine
END CATCH

--3.Create a transaction that transfers 10,000 from AccountID 100 to AccountID 101 using TRY/CATCH; 
--COMMIT if both updates succeed and ROLLBACK if an error occurs.
Create procedure TrxWork
@Amount decimal(18,2),
@AccountID1 int,
@AccountID2 int
as
begin
BEGIN TRY
	BEGIN TRANSACTION;
		update Accounts set Balance=Balance-@Amount where AccountID=@AccountID1
		update Accounts set Balance=Balance+@Amount where AccountID=@AccountID2
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH 
	IF @@TRANCOUNT>0
		ROLLBACK TRANSACTION
			Select ERROR_MESSAGE() as msg
END CATCH
end

Exec TrxWork @Amount=1000,@AccountID1=100,@AccountID2=101

select * from Accounts where AccountID in (100,101)
update Accounts set Balance=Balance+1000 where AccountID=100


--ROW Counts
update Accounts set Balance=Balance+1000 where AccountID=1001
If @@ROWCOUNT=0
	BEGin
		Print('Account not present')
	END

--Write an UPDATE statement for Accounts that changes the status of AccountID = 999 to Inactive, 
--then use @@ROWCOUNT to print Account Found if one row was affected, otherwise print Account Not Found.
Update Accounts set AccountStatus='Inactive' where AccountID = 999
	If (@@ROWCOUNT=1)
		print('Account Found')
	else
	    print('Account Not Found')


--Modify your TrxWork procedure so that it checks whether both source and destination accounts exist; 
--if either account is missing, use THROW to generate an error and let the CATCH block rollback the transaction.
Alter procedure TrxWork
@Amount decimal(18,2),
@AccountID1 int,
@AccountID2 int
as
begin
BEGIN TRY
	BEGIN TRANSACTION;
		If Exists(Select 1 from accounts where AccountID=@AccountID1)
			BEGIN 
				update Accounts set Balance=Balance-@Amount where AccountID=@AccountID1
			END 
		ELSE
			BEGIN 
					THROW 50001,'Source Account Doesnot Exist',1
			END 
		If Exists(Select 1 from accounts where AccountID=@AccountID2)
			BEGIN 
			update Accounts set Balance=Balance+@Amount where AccountID=@AccountID2
			END
		ELSE
			BEGIN 
					THROW 50001,'Destination Account Doesnot Exist',1
			END 
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH 
	IF @@TRANCOUNT>0
		ROLLBACK TRANSACTION
			Select ERROR_MESSAGE() as msg
END CATCH
end

Exec TrxWork @Amount=1000,@AccountID1=102,@AccountID2=101