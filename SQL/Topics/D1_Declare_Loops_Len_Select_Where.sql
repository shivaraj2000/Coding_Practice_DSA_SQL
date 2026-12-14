Use [BankingDB]
--Create a variable called @EmployeeName and store your name in it.
Declare @name varchar(20) ='Shivaraj';
print(@name)

--Create two variables
Declare @Age int = 26;
Declare @Salary int =3856496;
Declare @City varchar(50)='Benagaluru'
Select  @Age as age, @Salary as salary, @City as city

--Create a variable @Number = 25 Convert it into VARCHAR and print it.
Declare @Number int =25
Print (Cast(@Number as varchar(20)))
Select(Cast(@number as varchar(20)))



--Question 4 – RIGHT Function Using the variable:@i = 7 Produce this output:0007
Declare @i int=7
Select(RIGHT('0000'+CAST(@i as varchar),4))


--Question 5 – Customer Number Using the same variable: @i = 7 
--Generate this output: CUST0007
Declare @i int=7
Select concat('CUST',RIGHT('0000'+cast(@i as varchar),4))
Select ('CUST'+RIGHT('0000'+cast(@i as varchar),4))

--Question 6 – LEFT Function the below DECLARE @Name VARCHAR(50) = 'Shivaraj'
--Print only: Shiv Concepts covered: LEFT()
DECLARE @Name VARCHAR(50) = 'Shivaraj'
select(left(@name,4))

--Question 7 – LEN FunctionUsing the same variable: DECLARE @Name VARCHAR(50) = 
--'Shivaraj'; Find the length of the string.
DECLARE @Name VARCHAR(50) = 'Shivaraj'
Select(Len(@name))

--Question 8 – UPPER and LOWER
DECLARE @City VARCHAR(50) = 'Bengaluru';
Select UPPER(@City)
Select Lower(@City)

--Question 9 – DATEADD Write SQL to display: Today's date Tomorrow's dateb30 days before today
select GETDATE()
select DATEADD(DAY,1,GetDate())
select DATEADD(Day,-30,getDate())

--Question 10 – WHILE Loop Write a WHILE loop that prints:
Declare @i int =1;
while @i<=5
begin
select (@i)
set @i=@i+1;
end