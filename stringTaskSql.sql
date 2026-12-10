create database string_and_mathematics;
use string_and_mathematics;
use db_tasks; 
show tables;
select * from more_than_five_employee;

select concat(emp_name ,' , ',salary)as name_with_salary from employee_details;
select upper(emp_name) from employee_details;
select lower(emp_name) from employee_details;
select length(emp_name) from employee_details;
select substring(emp_name, 1,3) from employee_details;
select replace(emp_name,'ran','***')from employee_details;
select replace (emp_name,'ee','$$')from employee_details;

-- math function

select abs(1.5);
select abs(-1.5689);
select floor(2.2);
select ceil(1.56);
select round(1.4);
select round(rand()*1000) ;

select  power(10,2);
select sqrt(25) as squre_root;

delimiter :
create procedure employee_count (in id int,out res int)
begin 
select count(emp_id) as total into res from employee_details where dept_id=id;
end:
delimiter ;
select emp_name from employee_details;

drop procedure employee_count;
set @id=1;
call employee_count(@id,@res);
select @res;


delimiter :
create procedure increase_by_10(inout n int)
begin
set n=n+10;
end :
delimiter ;


set @n=15;
call increase_by_10(@n);
select @n;


delimiter :
create procedure max_salary(out result decimal(10,2),out Ename varchar(20))
begin
select salary ,emp_name into result,Ename from employee_details where salary = (select max(salary) from employee_details);
end :
delimiter ;


call max_salary(@max_salary,@xyz);
select @max_salary as salary,@xyz as emp_name;



select * from employee_details;

select emp_name, case ifnull( dept_id,0)
			when 1 then "it" 
			when 2 then 'hr'
            when 3 then 'kekkuran mekkuran'
            when 4 then 'lojak mojak'
            when 5 then 'sales'
            when 0 then 'no -department'
            
          			
            end   as department from employee_details;            
drop procedure max_salary;

create database string_practice;
use string_practice;


create table employee(emp_id int primary key,
					  emp_name varchar(50),
                      email varchar(100),
                      dept varchar(30),
                      salary decimal(10,2),
                      commission decimal(10,2),
                      joining_date date,
                      relieving_date date,
                      phone varchar(15),
                      city varchar(30));
                      

INSERT INTO employee VALUES
(1,'Manikumar','mani@gmail.com','Java',45000,5000,'2020-01-15',NULL,'9876543210','Chennai'),
(2,'Arun','arun@yahoo.com','Python',35000,NULL,'2021-05-20','2024-08-15','9876543211','Bangalore'),
(3,'Kumar','kumar@gmail.com','Java',60000,8000,'2019-11-10',NULL,'9876543212','Chennai'),
(4,'Priya','priya@gmail.com','Testing',30000,NULL,'2022-03-25','2025-06-30','9876543213','Hyderabad'),
(5,'Anitha','anitha@yahoo.com','Python',28000,2000,'2023-07-01',NULL,'9876543214','Chennai'),
(6,'Vijay','vijay@gmail.com','Java',55000,6000,'2018-09-12','2023-12-31','9876543215','Pune'),
(7,'Suresh','suresh@gmail.com','Testing',32000,NULL,'2024-01-05',NULL,'9876543216','Bangalore'),
(8,'Divya','divya@yahoo.com','Python',40000,3000,'2025-02-14',NULL,'9876543217','Hyderabad'),
(9,'Manoj','manoj@gmail.com','Java',48000,NULL,'2025-08-18','2026-04-10','9876543218','Chennai'),
(10,'Kavitha','kavitha@gmail.com','Testing',25000,1500,'2026-01-10',NULL,'9876543219','Pune'),
(11,'Gokul','gokul@yahoo.com','Java',65000,10000,'2017-06-22','2022-11-30','9876543220','Bangalore'),
(12,'Meena','meena@gmail.com','Python',37000,NULL,'2026-05-15',NULL,'9876543221','Hyderabad');

insert into employee values(13,'mona','mona@gmail.com','Python',37000,NULL,'2026-10-20',NULL,'9876543221','Hyderabad');

select * from employee;
-- employee who have joined past 6 month
select * from employee where  joining_date>=date_sub(curdate(), interval 6 month);

-- employee who have joined past 30 days
select * from employee where joining_date>=date_sub(curdate(), interval 30 day);

-- employee who have joined b/w past 2 years and  past 1 year
select * from employee where joining_date between (date_sub(curdate(),interval 2 year)) and (date_sub(curdate(),interval 1 year));

-- upper case and length of the name
select upper(emp_name),length(emp_name) from employee;

-- display employee and monthly salary after add 10% hike
select emp_name , salary ,round((salary + salary*0.1)) as  after_HIKE from employee;


-- display employee name  and total salary ( salary + commission) replacing null commission with zero 
select emp_name, salary,ifnull(commission,0.00)+ salary as total_salary from employee;

-- display employee name and classify  their salary 

select emp_name, if( salary>50000 and dept='java', 'Senior Developer', 
		if(salary>=40000 and dept='python', 'Python Developer','other_employee'))as designation from employee;
        
select emp_name, case when salary > 50000 and dept='java' then 'Senior Developer '
						when salary>=40000 and dept='python' then  'python depveloper'
                        else 'other_employee' end as designation from employee;
                        
select emp_name, case when salary >= 50000 and dept='java' then 'Senior Developer '
						when salary>=40000 and dept='python' then  'python depveloper'
                        when  salary<50000 then 'other_employee' end as designation from employee;
        

select * from employee;


use db_tasks;
show tables;
select * from employee_project;

select e.emp_name,d.dept_name,ep.project_id,p.budget from employee_details e left join department d on e.dept_id=d.dept_id  left join employee_project ep on ep.emp_id=e.emp_id left join project p on ep.project_id=p.project_id;


select * from employee_details e where 1<(select count(emp_id) from employee_details e2 where e.dept_id=e2.dept_id);

show databases;

