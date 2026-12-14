--Day16 CTE's inside SP's
create procedure GetLatestAccountTransaction
@AccountID int
as
begin
		with LatestAccountTRx as 
		(
		Select TransactionID,Amount,TransactionDate,
		ROW_NUMBER() Over(partition by accountid order by TransactionDate desc) as rn
		from Transactions  where AccountID=@AccountID )
		select * from LatestAccountTRx where rn=1
end

Exec GetLatestAccountTransaction @AccountID=100

--SP + WIndows function
--Create a Stored Procedure GetAccountTransactionAnalysis that accepts @AccountID and returns each transaction's TransactionID, Amount,
--TransactionDate, its ROW_NUMBER() ordered by date descending, and the previous transaction amount using LAG() ordered by date ascending.
create procedure GetAccountTransactionAnalysis
@AccountID int
as
begin
		select TransactionID,Amount,TransactionDate,
		ROW_NUMBER() Over (Partition by accountid order by transactiondate desc) as rn,
		LAG(amount) over(Partition by accountid order by transactiondate) as previousVal
		from Transactions
		where AccountID=@AccountID
end

Exec GetAccountTransactionAnalysis @AccountID=100

--SP + Perormance Basics
--Create a Stored Procedure GetHighValueTransactions that accepts @MinAmount and returns only TransactionID, AccountID, Amount, and
--TransactionDate for transactions greater than or equal to @MinAmount; do not use SELECT *.
create procedure GetHighValueTransactions
@MinAmount decimal(18,2)
as 
begin 
	select TransactionID,AccountID,Amount,TransactionDate from Transactions
	where Amount>=@MinAmount
end

Exec GetHighValueTransactions @MinAmount=10000