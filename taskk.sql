create database task;
use task;
#task-1, creating and inserting values into table

create table students(
id int auto_increment primary key,
name varchar(50),
course varchar(50));
insert into students(id,name,course)values
(1,"ram","python"),
(2,"john","java"),
(3,"sara","react"),
(4,"ravi","sql");
select*from students;
# task-2 ,deleting and rollback

set autocommit=0;
delete from students
where id=2;
rollback; #Did the deleted row come back?-yes

#task-3, commit ex
delete from students
where id=3;
commit;#Can you bring the row back using ROLLBACK?-no

#task 4, delete without where
delete from students;
set sql_safe_updates=0;
rollback;# What happened to the data?-only data has deleted its struture remained same and the deleted data as rollbacked

#task-5,truncate
TRUNCATE TABLE students;
rollback;# Did the rows come back?-no

#task-6,identify the command
-- 1.delete
-- 2.truncate
-- 3.drop
-- 4.rollback
-- 5.commit