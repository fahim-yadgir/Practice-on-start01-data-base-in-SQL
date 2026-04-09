use start01;


select * from start01;

-- update start01 
-- set salary = 127865
-- where id in( 100,104,101);
-- select * from start01;

select Name,salary
from start01
where salary = (select max(salary) from start01);

select name , salary
from start01
where salary < 127865;

select name
from start01
where name like '%n';

select name,salary
from start01
order by salary desc
limit 1 offset 1;

select name,salary
from start01
where salary = (select max(salary) from start01
				where salary < (select max(salary) from start01));

select * from start01;

select id,name,gender
from start01
where gender = "female";

select gender,count(*) as count_gender
from start01
group by gender;

select gender,count(*) as male_count
from start01
where gender = "male";

alter table start01
add bonus int not null default 5000;

update start01
set salary = salary + bonus;

select name ,salary,bonus,(salary + bonus)as total_salary
from start01;

update start01
set salary = (salary - 10000)
where id=101;
