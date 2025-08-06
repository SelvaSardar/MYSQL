create database Task1;
use Task1;
show databases;

create table 
EmployeeTask(EmpId int primary key,
EmpName varchar(30),
Gender varchar(10),
Dept varchar(30),
Experience int,
Salary int);

insert into EmployeeTask values(1,'Sardar','Male','Manager',12,2700000);
insert into EmployeeTask values(2,'Latha','Female','HR',10,2400000);
insert into EmployeeTask values(3,'Sakthi','Male','Manager',12,2600000);
insert into EmployeeTask values(4,'Selva','Male','Developer',8,2000000);
insert into EmployeeTask values(5,'Dharshini','Female','Analysis',7,1600000);
insert into EmployeeTask values(6,'Sowmiya','Female','Teseter',5,1800000);
insert into EmployeeTask values(7,'Mohan','Male','Designer',4,1300000);
insert into EmployeeTask values(8,'Devi','Female','Developer',8,1900000);
insert into EmployeeTask values(9,'Barath','Male','Tester',3,1200000);
insert into EmployeeTask values(10,'Rithish','Male','Designer',7,1400000);

select * from EmployeeTask;

/* Average Salary */
select Dept,sum(Salary) as Over_Salary
from EmployeeTask 
Group by Dept 
having sum(Salary)>2500000;

/* avg,min,max,total */
select Dept,
sum(salary)   as Total_salary,
avg(salary)   as Average_salary,
min(salary)   as Min_salary,
max(salary)   as Max_salary
from EmployeeTask
group by Dept;

/* Largest */
select Dept,avg(Experience) as Average_experience 
from EmployeeTask
group by Dept 
having avg(Experience)>5;

/* High Average */
Select Gender, avg(Salary)as Avg_salary
 From EmployeeTask
Group by Gender;

/*  */

/* Project Task */
create database ProjectTask;
use ProjectTask;
show databases;
create table ProjectAssignments(empId int,ProjectId int,HoursSpent int);
insert into ProjectAssignments(empId, ProjectId, HoursSpent)values (1, 101, 10),(2, 101, 15),(3, 101, 12),(1, 102, 20),(2, 102, 18);
insert into ProjectAssignments(empId, ProjectId, HoursSpent)values (4, 103, 25),(5, 103, 30),(3, 103, 22),(4, 101, 17),(5, 102, 15);

select * from ProjectAssignments;

/* Find Total */
select ProjectId, SUM(HoursSpent) as TotalHours from ProjectAssignments group by ProjectId;

/* Find Highest */
select ProjectId, SUM(HoursSpent) as TotalHours from ProjectAssignments group by ProjectId order by TotalHours desc limit 1;