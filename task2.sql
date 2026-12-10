show databases;
create schema db_tasks;
use db_tasks;
create table Students
		(Student_Id int primary key unique auto_increment,
        Student_Name varchar(100) not null,
        Gender enum("Male","Female") not null,
        Date_of_Birth date,
        Email varchar(150),
        Marks decimal(5,2) not null) auto_increment 101;
        
insert into Students(Student_name,gender,date_of_birth,email,marks) values
				("Noorul Ameen","Male","1998-11-28","noorulworld@gmail.com",392.00);
                
select * from students;
desc students;
insert into Students(Student_name,gender,date_of_birth,email,marks) values
				("Ajith","Male","1978-11-28","ajith@gmail.com",395.00),
                ("Vijay","Male","1970-06-23","josephvijay@gmail.com",392.00);

        
						
insert into Students(Student_name,gender,date_of_birth,email,marks) values
				("Vijay","Male","1974-06-22","vijay@gmail.com",500.00),
("Ajith Kumar","Male","1971-05-01","ajith@gmail.com",450.00),
("Suriya","Male","1975-07-23","suriya@gmail.com",425.00),
("Vikram","Male","1966-04-17","vikram@gmail.com",400.00),
("Dhanush","Male","1983-07-28","dhanush@gmail.com",375.00),
("Karthi","Male","1977-05-25","karthi@gmail.com",350.00),
("Sivakarthikeyan","Male","1985-02-17","siva@gmail.com",325.00),
("Vijay Sethupathi","Male","1978-01-16","vijaysethupathi@gmail.com",300.00),
("Kamal Haasan","Male","1954-11-07","kamal@gmail.com",475.00),
("Rajinikanth","Male","1950-12-12","rajini@gmail.com",500.00),
("Jayam Ravi","Male","1980-09-10","jayamravi@gmail.com",275.00),
("Silambarasan","Male","1983-02-03","simbu@gmail.com",325.00),
("Karthik Sivakumar","Male","1977-05-25","karthik@gmail.com",250.00),
("Prabhu Deva","Male","1973-04-03","prabhudeva@gmail.com",225.00),
("Arya","Male","1980-12-11","arya@gmail.com",250.00),
("Nayanthara","Female","1984-11-18","nayanthara@gmail.com",400.00),
("Trisha","Female","1983-05-04","trisha@gmail.com",375.00),
("Samantha","Female","1987-04-28","samantha@gmail.com",350.00),
("Sai Pallavi","Female","1992-05-09","saipallavi@gmail.com",300.00),
("Keerthy Suresh","Female","1992-10-17","keerthy@gmail.com",325.00);

select * from students;

update students set student_name="vishal" where student_name="arya";
delete from students where student_id=104;


create table Products
		(Product_Id int primary key auto_increment,
        Product_Name varchar(30) not null,
        Price decimal(10,2) not null,
        Product_Description text,
        Mfg_Date date,
        Avl_Status enum("Available", "Out of Stock","Limited Stock") )auto_increment 1001;
        
        show tables;
        
insert into products (product_name,price,Product_description,mfg_date,avl_Status) values
				
                ("Samsung LED TV",39999.00,"Watch with more HD","2026-01-01","Available"),
("iPhone 16",79999.00,"Latest Apple smartphone","2026-01-05","Limited Stock"),
("Dell Laptop",55999.00,"High performance laptop","2026-01-10","Available"),
("Sony Headphones",4999.00,"Wireless noise cancelling headphones","2026-01-12","Out of Stock"),
("HP Keyboard",1299.00,"Wireless keyboard","2026-01-15","Available"),
("Logitech Mouse",899.00,"Optical wireless mouse","2026-01-18","Limited Stock"),
("OnePlus Mobile",32999.00,"Fast charging smartphone","2026-01-20","Available"),
("LG Refrigerator",28999.00,"Double door refrigerator","2026-01-22","Out of Stock"),
("Whirlpool Washing Machine",24999.00,"Fully automatic washing machine","2026-01-25","Available"),
("Canon Camera",45999.00,"Professional digital camera","2026-02-01","Limited Stock"),
("Boat Earbuds",1999.00,"Bluetooth wireless earbuds","2026-02-05","Available"),
("Lenovo Laptop",48999.00,"Laptop for office and study","2026-02-08","Out of Stock"),
("Apple iPad",42999.00,"Tablet with high resolution display","2026-02-10","Available"),
("Samsung Galaxy Watch",15999.00,"Smart watch with fitness tracking","2026-02-12","Limited Stock"),
("Mi Power Bank",1499.00,"20000mAh fast charging power bank","2026-02-15","Available"),
("JBL Speaker",5999.00,"Portable Bluetooth speaker","2026-02-18","Out of Stock"),
("Acer Monitor",11999.00,"Full HD computer monitor","2026-02-20","Available"),
("Realme Mobile",18999.00,"Smartphone with powerful processor","2026-02-22","Limited Stock"),
("Philips Mixer",3499.00,"Powerful kitchen mixer grinder","2026-02-25","Available"),
("Prestige Cooker",2499.00,"Stainless steel pressure cooker","2026-03-01","Out of Stock"),
("Asus Laptop",67999.00,"Gaming laptop with high performance","2026-03-05","Available"),
("Oppo Mobile",25999.00,"Smartphone with advanced camera","2026-03-08","Limited Stock"),
("Toshiba Hard Disk",4999.00,"1TB external storage device","2026-03-10","Available"),
("SanDisk Pendrive",799.00,"128GB USB flash drive","2026-03-15","Out of Stock"),
("Apple AirPods",14999.00,"Premium wireless audio experience","2026-03-20","Limited Stock");
select product_id,product_name from products where price>50000;


create table  Employees (Emp_Id int primary key auto_increment,
						Emp_Name varchar(35) not null,
                        Ph_No varchar(13) not null,
                        Salary double,
                        Joining_Date_And_Time datetime not null,
                        Emp_Type enum("Full Time","Part Time","Contract")) auto_increment 501;
                        show tables;
                        
desc  employees;

insert into employees (emp_name,ph_No,salary,joining_date_and_time,emp_type,gender) values
				('Virat Kohli', '+917878787801', 200000, '2008-08-18', 'Full time', 'male'),
('Rohit Sharma', '+917878787802', 190000, '2007-06-23', 'Part time', 'male'),
('Sachin Tendulkar', '+917878787803', 250000, '1989-12-18', 'Contract', 'male'),
('Smriti Mandhana', '+917878787804', 180000, '2013-04-10', 'Full time', 'female'),
('Harmanpreet Kaur', '+917878787805', 175000, '2009-03-07', 'Part time', 'female'),
('Mithali Raj', '+917878787806', 160000, '1999-06-26', 'Contract', 'female'),
('Jhulan Goswami', '+917878787807', 150000, '2002-01-06', 'Full time', 'female'),
('Shafali Verma', '+917878787808', 145000, '2019-09-24', 'Part time', 'female'),
('Jemimah Rodrigues', '+917878787809', 170000, '2018-02-13', 'Contract', 'female'),
('Deepti Sharma', '+917878787810', 165000, '2014-11-28', 'Full time', 'female'),
('Rahul Dravid', '+917878787811', 180000, '1996-04-03', 'Part time', 'male'),
('Yuvraj Singh', '+917878787812', 160000, '2000-10-03', 'Contract', 'male'),
('Richa Ghosh', '+917878787813', 135000, '2020-02-12', 'Full time', 'female'),
('Anjum Chopra', '+917878787814', 155000, '1995-02-12', 'Part time', 'female'),
('Suresh Raina', '+917878787815', 150000, '2005-07-30', 'Contract', 'male');
                select * from employees;
	delete from employees;
    
    alter table employees add Gender enum("Male","Female");
    select * from employees;
    show tables;
    
    create table Banking(Acc_No varchar(16) primary key ,
						Customer_Name varchar(30) not null,
                        Balance int default 0,
                        Acc_Opening_Date date,
                        Acc_Type enum("Savings","Current","FD","OD") not null,
                        Loan_Status enum("Approved","Pending","Rejected")); 
                        
                        
	insert into banking values
						
                        ('147865901', 'M K Stalin', 2000000, '2000-01-01', 'FD', 'Pending'),
('147865902', 'Narendra Modi', 3500000, '2001-02-15', 'Current', 'Approved'),
('147865903', 'Rahul Gandhi', 1800000, '2002-03-10', 'Savings', 'Rejected'),
('147865904', 'Amit Shah', 2500000, '2003-04-20', 'OD', 'Pending'),
('147865905', 'Sonia Gandhi', 2200000, '2004-05-12', 'Current', 'Approved'),
('147865906', 'Nirmala Sitharaman', 1900000, '2005-06-18', 'Savings', 'Rejected'),
('147865907', 'Arvind Kejriwal', 1500000, '2006-07-22', 'OD', 'Approved'),
('147865908', 'Mamata Banerjee', 1700000, '2007-08-14', 'Current', 'Pending'),
('147865909', 'Pinarayi Vijayan', 1600000, '2008-09-25', 'Savings', 'Approved'),
('147865910', 'Akhilesh Yadav', 1400000, '2009-10-05', 'OD', 'Rejected'),
('147865911', 'Priyanka Gandhi', 2100000, '2010-11-16', 'Current', 'Approved'),
('147865912', 'Nitish Kumar', 1300000, '2011-12-08', 'Savings', 'Pending'),
('147865913', 'K Chandrashekar Rao', 2300000, '2012-01-19', 'OD', 'Rejected'),
('147865914', 'Uddhav Thackeray', 1750000, '2013-02-27', 'Current', 'Pending'),
('147865915', 'Droupadi Murmu', 2400000, '2014-03-30', 'Savings', 'Approved');
select * from banking;


create table Events_Management( Event_Id int Primary key,
								Event_Name varchar(20) not null,
                                Star_Date datetime,
                                Ticket_Price int not null,
                                Event_Details text not null);
                                
                                
insert into Events_management values 
					(8155,"Macha Yarra Ivango","2026-12-12 11.59",200,"Funnukku Nanga Guarantee"),
                    (8115, 'Cooku With Comali', '2026-12-12 11:59:00', 200, 'Cooking with a comedy twist'),
(8156, 'Bigg Boss Tamil', '2026-12-13 12:30:00', 250, 'Unexpected drama and emotions'),
(8157, 'Super Singer', '2026-12-14 18:00:00', 150, 'Amazing voices on one stage'),
(8158, 'Neeya Naana', '2026-12-15 19:00:00', 180, 'Two sides of every opinion'),
(8159, 'KPY', '2026-12-16 20:00:00', 120, 'Fresh comedy talents'),
(8160, 'Start Music', '2026-12-17 17:30:00', 200, 'Music and exciting challenges'),
(8162, 'Jodi Are U Ready', '2026-12-19 19:30:00', 160, 'Powerful dance performances'),
(8163, 'KPY Champions', '2026-12-20 20:00:00', 140, 'Talented comedians in action'),
(8165, 'Sun Kudumbam Awards', '2026-12-22 18:00:00', 300, 'Celebrating television stars'),
(8166, 'Dance Jodi Dance', '2026-12-23 19:00:00', 170, 'Rhythm, energy and creativity'),
(8167, 'Tamizha Tamizha', '2026-12-24 20:00:00', 130, 'Real people and real opinions'),
(8168, 'Comedy Junction', '2026-12-25 17:00:00', 110, 'A perfect weekend laugh'),
(8169, 'Sa Re Ga Ma Pa', '2026-12-26 18:30:00', 190, 'A celebration of musical talent'),
(8171, 'Vanakkam Tamizha', '2026-12-28 08:00:00', 90, 'Start your day with the latest updates'),
(8174, 'Vijay Awards', '2026-12-31 20:00:00', 280, 'Honouring cinema achievements');
use db_tasks;

select * from events_management;
show tables;

desc  banking;
alter table banking add column opening_Date datetime default '2026-11-02 9:30';
select * from banking;
alter table banking drop column opening_date;

alter table banking modify column customer_name varchar(100);

desc employees_details;
alter table employees modify column name varchar(50) not null;

alter table employees rename column salary to emp_salary;
alter table employees rename column emp_name to name;
alter table employees add column Email_Id varchar(30);
alter table employees drop column email_id;
alter table employees change column ph_no phone_no varchar(15);
desc students;

alter table students add column ph_no varchar(15);
alter table students  modify column phone_no varchar(15) unique;

alter table students rename column ph_no to phone_no;
alter table employees add constraint emp_salary check(emp_salary>0);
alter table employees modify column emp_salary double default 15000;
select * from employees_Details;
insert into employees (name,phone_no,joining_Date_and_time,emp_type,gender) values("madhan","+917878787812", current_timestamp(),"contract","male");

alter table employees rename to employees_Details;
show tables;

select count(emp_id) from employees_Details;
select sum(emp_salary) from employees_Details;
select avg(emp_salary) from employees_details;
select max(emp_salary) from employees_details;
select min(emp_salary) from employees_details;

select  max(emp_salary),min(emp_salary), max(emp_salary)-min(emp_salary) from employees_details ;

create table yesOrNo (avail boolean default 0);
insert into yesorno  values(true),
							(false),
                            (false),
                            (true),
                            (true);
select * from yesorno;
show tables;
show databases;
use db_tasks;
desc employees_details;
alter table employees_details rename to employees;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    city VARCHAR(30),
    bonus DECIMAL(10,2),
    email VARCHAR(100)
);



INSERT INTO employee VALUES
(101, 'Arun', 25, 'IT', 35000, 2, 'Chennai', 5000, 'arun@gmail.com'),
(102, 'Bala', 30, 'HR', 45000, 5, 'Bangalore', 7000, 'bala@gmail.com'),
(103, 'Charan', 28, 'IT', 55000, 4, 'Hyderabad', 8000, NULL),
(104, 'Divya', 24, 'Finance', 30000, 1, 'Chennai', 3000, 'divya@gmail.com'),
(105, 'Eswar', 35, 'IT', 75000, 8, 'Mumbai', 12000, 'eswar@gmail.com'),
(106, 'Fathima', 27, 'HR', 40000, 3, 'Chennai', NULL, 'fathima@gmail.com'),
(107, 'Gokul', 32, 'Finance', 60000, 6, 'Bangalore', 9000, NULL),
(108, 'Hari', 29, 'IT', 50000, 5, 'Chennai', 6000, 'hari@gmail.com'),
(109, 'Indhu', 26, 'Marketing', 38000, 2, 'Hyderabad', 4000, 'indhu@gmail.com'),
(110, 'Jeeva', 40, 'HR', 80000, 12, 'Mumbai', 15000, 'jeeva@gmail.com'),
(111, 'Karthik', 23, 'IT', 28000, 1, 'Chennai', 2000, NULL),
(112, 'Lavanya', 31, 'Finance', 65000, 7, 'Bangalore', 10000, 'lavanya@gmail.com'),
(113, 'Manoj', 34, 'Marketing', 70000, 9, 'Hyderabad', 11000, 'manoj@gmail.com'),
(114, 'Nisha', 28, 'HR', 42000, 4, 'Chennai', 5000, 'nisha@gmail.com'),
(115, 'Praveen', 36, 'IT', 90000, 10, 'Mumbai', NULL, 'praveen@gmail.com'),
(116, 'Ramya', 25, 'Finance', 32000, 2, 'Chennai', 3500, 'ramya@gmail.com'),
(117, 'Sanjay', 29, 'Marketing', 48000, 4, 'Bangalore', 6000, 'sanjay@gmail.com'),
(118, 'Tamil', 33, 'IT', 62000, 7, 'Hyderabad', 9000, 'tamil@gmail.com'),
(119, 'Uma', 27, 'HR', 37000, 3, 'Mumbai', 4500, NULL),
(120, 'Vijay', 38, 'Finance', 85000, 11, 'Chennai', 14000, 'vijay@gmail.com');


select emp_name,salary,salary+5000 from employee;

select emp_name,salary,salary-2000 from employee;
select emp_name,salary*12  as annual_salary from employee;
select emp_name, salary/2 as half_salary from employee;
select emp_name,salary%1000 as reminder from employee;
select emp_name,salary, bonus as double_damaka, salary+bonus as total from employee where salary+bonus>60000;
select emp_name,salary from employee where salary-5000<40000;
select emp_name, salary*12 as annual_salary from employee where salary*12>600000;
select emp_name,salary from employee where salary%5000=0;
select emp_name,salary, salary*2 as double_salary from employee where salary*2>100000;

select emp_name,department from employee where department="it";
select emp_name, department from employee where department <> "hr";

select emp_name,salary from employee where salary>50000;
select emp_name,salary from employee where salary<40000;
select emp_name,age from employee where age>=30;

desc employee;
select emp_name ,experience from employee where experience <=3;
select emp_name,city from employee where city="chennai";
select emp_name,department from employee where department<>"finance";
select emp_name,bonus from employee where bonus>=8000;
select emp_name,age from employee where age<>25;
select emp_name ,department,city from employee where department in ("hr","it")  and city in ("mumbai","chennai");
select emp_name,age,experience from employee where age>=30 and experience>5;
select emp_name,city, salary  from employee where city="chennai" and salary<40000;
select emp_name,city, department  from employee where department="hr" and salary>40000;
select emp_name, age, salary from employee where age>25 and salary<60000;
select emp_name ,department,city from employee where department in ("hr","it");
select emp_name ,department,city from employee where city in ("chennai","mumbai");
select emp_name ,salary  from employee where salary not  between 30000 and 80000;
select emp_name ,age,experience from employee where age<25 or experience>=8;
select emp_name ,department,salary from employee where department ="finance" or salary>=75000;
select emp_name ,city from employee where city <>"chennai";
select emp_name ,department from employee where department <>"it";
select emp_name ,salary from employee where salary <=50000;
select emp_name ,age from employee where age not between 25 and 35 order by age ;
select emp_name ,city from employee where city not in ("bangalore","mumbai") limit 5 offset 10 ;
select emp_name ,salary from employee where salary between 30000 and 60000;
select emp_name ,age from employee where age between 25 and 35;
select emp_name ,department from employee where department in ("it","hr","finance");
select emp_name ,city from employee where city in ("chennai","mumbai","bangalore");
select emp_name  from employee where emp_name like "A%";









show databases;
use database_01;


create table video( id int primary key auto_increment,title varchar(30) not null, description text not null );
create table command (c_id int not null , commands text);

alter table command add constraint foreign key(c_id) references video(id);

alter table command drop foreign key not null c_id;
desc command;

show databases;

use database_01;
show tables;
desc video;
desc command;

insert into  video (title,description) values ("Video_01","first video"),("Video_02","Second Video");
select * from command;
insert into command (c_id,commands) values(1,"about life");
insert into command (c_id,commands) values(1,"well done");
insert into command (c_id,commands) values(2,"we are not done yet");
insert into command (c_id,commands) values(3,"about life");

select * from video;

select * from video v left join command c on v.id=c.c_id union
select * from video v right join command c on v.id=c.c_id;
select * from command c left join video v on c.c_id=v.id;
insert into video (title) values("Video_03");
insert into video (title) values("Video_04");
alter table video modify description  text null;





use db_tasks;

delimiter :
create procedure total_no_of_employee(in id int)
begin 
select count(emp_id) as Total_No_Of_Employees from employee_details where dept_id=id;
end :
delimiter ;

set @id=2;
call total_no_of_employee(@id);
drop procedure total_no_of_employee;


delimiter :
create procedure highest_to_earn (out res decimal(10,2))
begin
select salary into res  from employee_details where salary = (select max(salary) from employee_details);
end :

delimiter ;
call highest_to_earn(@salary);
select @salary;
drop procedure highest_to_earn;


delimiter :
create procedure emp_id_of_highest(out res int,out n varchar(20))
begin 
select emp_id, emp_name from employee_details where salary=150000;
end :
delimiter ;

call emp_id_of_highest(@id,@ename);

delimiter :
create procedure find_the_salary(in id int, out n varchar(20),out sal decimal(10,2) )
begin 
select  emp_name,salary into n,sal  from employee_details where emp_id=id;
end :
delimiter ;
drop procedure find_the_salary;
set @id=108;
call find_the_salary(@id,@ename,@sal);
select @ename,@sal;






                        
                        
