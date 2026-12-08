create database SQLLearn

--1.create employees and department table
create table SQLLearn.dbo.TableEmployee
(
Empl_ID int primary key , Empl_name varchar(10) , Empl_Dept_ID int , Empl_Role varchar(10) , Empl_Sal decimal(10,2)
)

Insert into TableEmployee(Empl_ID,Empl_name,Empl_Dept_ID,Empl_Role,Empl_Sal)
values
(1,'Ram', 101 ,'Manager' , 90000),
(2,'Murali', 103 ,'QA' , 60000),
(3,'Ria', 104 ,'Developer' , 70000),
(4,'John', 105 ,'QA' , 60000),
(5,'Tom', 106 ,'Developer' , 70000)

Insert into TableEmployee(Empl_ID,Empl_name,Empl_Dept_ID,Empl_Role,Empl_Sal)
values(6,'Jack', NULL ,'Developer' , 70000)
Insert into TableEmployee(Empl_ID,Empl_name,Empl_Dept_ID,Empl_Role,Empl_Sal)
values(7,'Joe', 101 ,NULL , 70000)

Select * from TableEmployee

create table SQLLearn.dbo.TableDepartment(Depart_ID int primary key , Depart_Name varchar(10))

Insert into TableDepartment(Depart_ID,Depart_Name)
values
(101,'HR'),
(102,'VP'),
(103,'Testing'),
(104,'Developer'),
(106 , 'Support')

Insert into TableDepartment(Depart_ID,Depart_Name)
values
(107,'Ram')

Select * from TableDepartment

--2.JOINS & 3. Find department-wise employee counts and average salaries.
--Inner Join
Select d.Depart_name , count(e.empl_id) as Total_Empl_Count, 
avg(e.Empl_Sal) as Average_Sal from TableEmployee e 
Inner Join TableDepartment d
On
e.Empl_Dept_ID = D.Depart_ID
GROUP BY d.Depart_Name;

--Left join
Select d.Depart_name , e.Empl_name , e.Empl_Sal 
from TableEmployee e
left join TableDepartment d
on 
e.Empl_Dept_ID = D.Depart_ID

--Right join
Select d.Depart_name , e.Empl_name , e.Empl_Sal 
from TableEmployee e
right join TableDepartment d
on 
e.Empl_Dept_ID = D.Depart_ID

--Full outer
Select d.Depart_name , e.Empl_name , e.Empl_Sal 
from TableEmployee e
full outer join TableDepartment d
on 
e.Empl_Dept_ID = D.Depart_ID

--4.Filterting and aggregation
--where
Select * from TableEmployee
WHERE Empl_Sal>50000

--AND
Select Empl_name , Empl_Role from TableEmployee
where Empl_ID=2 and Empl_Sal=60000

--OR
Select * from TableEmployee
WHERE Empl_Role = 'QA'
OR Empl_Role = 'Developer';

--IN
Select * from TableEmployee
WHERE Empl_Role IN ('QA', 'Developer');

--NOT IN
Select * from TableEmployee
WHERE Empl_Role NOT IN ('QA', 'Manager');

--BETWEEN
Select * from TableEmployee
WHERE Empl_Sal between 60000 And 90000

--LIKE
Select * from TableEmployee
where Empl_name LIKE 'J%'

-- IS NULL
Select * from TableEmployee
where Empl_Dept_ID IS NULL;

--NOT NULL
Select * from TableEmployee
where Empl_Dept_ID IS NOT NULL;

--ORDER BY
Select * from TableEmployee
Order BY Empl_Sal Desc

--COUNT()
Select count(*) from TableEmployee

--SUM()
Select sum(Empl_Sal) as Total_Amount from TableEmployee

--MIN()
Select min(Empl_Sal) as Minimum_Sal from TableEmployee

--MAX()
Select MAX(Empl_Sal) as Max_Sal from TableEmployee

--AVG
Select avg(Empl_Sal) as Avg_Sal from TableEmployee

--GROUP BY
Select Empl_Role , COUNT(*) AS Total_Employees
from TableEmployee
GROUP BY Empl_Role;

--HAVING
Select Empl_Role , COUNT(*) AS Total_Employees
from TableEmployee
GROUP BY Empl_Role
Having count(*)>1 ;  
-----------
--SUBQUERIES
Select MAX(Empl_Sal) as Second_Highest
from TableEmployee
where Empl_Sal<
(
    Select MAX(Empl_Sal)
    from TableEmployee
);

--Inner query : Selects maximum sal from tablemployee which is 90000
--outerquery : Max(sal) < 90000 is 70k

--2. Identify employees without departments.
Select Empl_name from TableEmployee
where Empl_Dept_ID is Null

--3.Subquery examples
Select Empl_name , Empl_Role , Empl_Sal
from TableEmployee
Where
Empl_dept_ID In
(select Depart_ID from TableDepartment 
where Depart_Name='Testing')

Select * from TableEmployee
where Empl_Sal>
(
Select avg(Empl_sal) as AvgSal
from TableEmployee
)

--Inner query gives the avg salary from employee table
--Outer query checks which emplsal is greater than avg

--Subquery employee with less than avg salary
Select * from TableEmployee
Where Empl_Sal<
(
Select avg(Empl_Sal) as Average_Sal from TableEmployee
)

--Subquery calculates the average
--Outerquery gives employee details less than avg

--CTE
With HighSal As
(
Select * from TableEmployee
where Empl_Sal>60000
)
Select * from HighSal

With AverageSal As
(
Select avg(Empl_Sal) as Average from TableEmployee
)
Select * from AverageSal

With DepartmentCount As
(
Select Empl_Dept_ID ,count(Empl_ID) as EmployeeCount from TableEmployee
Group By Empl_Dept_ID
)
Select * from DepartmentCount

With HighEarnEmp As
(
Select Empl_name from TableEmployee
where Empl_Sal> 
(
Select avg(Empl_Sal) as Average from TableEmployee
)
)
Select * from HighEarnEmp

--HighEmp is the temporary CTE table name
-- We need employee name who is getting more than avg salary
--Used subquery to get the average and then filter it with the condition
-----
--Case when

Select Empl_name , Empl_Role , Empl_Sal ,
case
when Empl_Sal>80000 then 'High Salary'
when Empl_Sal>60000 then 'Medium Salary'
else
'Low Salary'
 END AS Salary_Category
 from TableEmployee

--Union and UnionAll
--Union

Select Empl_name from TableEmployee
Union
Select Depart_name from TableDepartment

--UnionAll
Select Empl_name from TableEmployee
Union All
Select Depart_name from TableDepartment

--Handling NULL
Select Empl_Name from TableEmployee
where Empl_Dept_ID is NULL

Select Empl_Name from TableEmployee
where Empl_Dept_ID is Not NULL 

