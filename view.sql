use example_data;
select * from employee;
select * from faculty;

create view dept_3 as select f_name ,salary from faculty where d_id=3;
show tables;
select * from dept_3;

-- if we use alter in view we use replace command not alter(if add or edit purpose)
create or replace view dept_3 as select f_id,f_name,salary from faculty where d_id=3;

drop view dept_3;