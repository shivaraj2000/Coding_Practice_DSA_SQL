With Numbers as 
(select 1 as Number
UNION ALL 
Select Number + 1 from Numbers where Number<5)
Select * from Numbers