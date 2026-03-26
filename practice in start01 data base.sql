use start01;


-- select * from start01;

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