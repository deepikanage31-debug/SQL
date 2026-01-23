create table Employee_details(
EmployeeID  serial primary key ,
FirstName varchar,
lastName varchar,
Email varchar,
PhoneNumber varchar,
HireDate date,
Salary decimal,
Department varchar,
IsActive boolean,
JobTitle varchar
);

--TASK 2:Insert data into the Employee_Details Table

insert into Employee_details(EmployeeID ,FirstName ,lastName,Email, PhoneNumber,HireDate,Salary ,Department,IsActive, JobTitle)

values('1','Amit','verma','amitverma@gmail.com','9876543210', '2020-03-20','40000.00', 'software engineer','True','IT'),
('2','Neha','sharma','nehasharma21@gmail.com', '9988776689','2019-11-12','51000.00','Finance','True','Accountant'),
('3','steven','davis','stevedavis.@gmail.com','8796535648','2016-05-21','45000.00','Marketing','False','Marketing manager'),
('4','David','Richardson','davidrichardson34@gmail.com','9458958962','2021-08-06','65000.00','operation lead','true','operation'),
('5','chen','yufei','chen.yufei@gamil.com','8899776678','2018-06-03','71200.00','HR','False','HR Executive')


insert into table name values ( column1,column2,column3,.....)

--TASK 3:Insert Data from a CSV File into the SQL Table

copy Employee_details from 'C:/Deepika/Employee_Details (4).csv' delimiter ',' csv header ;

--TASK 4:Update the Employee_Details Table

update Employee_details set Department = 0
where isactive = False ;

--TASK 5: Update the Employee_Details Table - Salary Increment

update Employee_details set salary =salary * 1.08 where isactive ='false'  And Department ='0' And JobTitle in ('HR manager','Financial','business Analyst','Data Analyst')

--TASK 6:Query to Find Employees with Custom Column Names

select Firstname , lastname, salary from employee_details where salary between 30000 and 50000

--TASK 7:Query to Find Employees with Custom Column Names  Query to Find Employees Whose FirstName Starts with 'A'

select firstname from Employee_details where firstname like 'A%'

--TASK 8:Delete Rows with EmployeeID from 1 to 5

delete from employee_details where employeeid between 1 and 5

--TASK 9: Rename Table and Columns

alter table employee_details rename to employee_database

alter table employee_database  rename column firstname to  Name 
alter table employee_database rename column lastname to surname

--TASK 10: Add State Column and Update Data in PostgreSQL

alter table employee_database add column state varchar(50) 

alter table employee_database alter column state set not null

update employee_database set state ='India' where isactive = true;

update employee_database set state ='USA' where isactive =False ;

