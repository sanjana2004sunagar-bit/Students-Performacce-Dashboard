create table student_table(
student_id number primary key,
student_name varchar2(50),
department varchar2(15),
semester number
);

create table attendance(
    attendance_id number primary key,
    student_id number,
    subject varchar2(50),
    attendance_percentage number
);

create table marks (
    mark_id number primary key,
    student_id number,
    subject varchar2(50),
    internal_marks number,
    final_marks number
);
select * from student_table;
select * from attendance;
select * from marks;

select s.student_name,a.subject, a.attendance_percentage, m.internal_marks, m.final_marks
from student_table s join attendance a on s.student_id = a.student_id 
join marks m on s.student_id = m.student_id
and a.subject = m.subject;

-- average marks per student
select student_id,
avg(final_marks) as average_marks from marks 
group by student_id;

select s.student_name,m.student_id,avg(m.final_marks) as average_marks 
from student_table s join marks m 
on s.student_id=m.student_id
group by s.student_name,m.student_id;

-- stdents with low attendance per subject
select s.student_id,a.subject,a.attendance_percentage from student_table s join attendance a 
on s.student_id=a.student_id
where a.attendance_percentage<75;

-- top performing students
select student_id,avg(final_marks) as toppers from marks
group by student_id order by toppers desc
fetch first 5 rows only;

--subject-wise average marks
select subject,avg(final_marks) as avg_marks from marks
group by subject;


select s.student_id,s.student_name,s.department,s.semester,a.subject,a.attendance_percentage, m.internal_marks,m.final_marks
from student_table s join attendance a on s.student_id = a.student_id
join marks m on s.student_id = m.student_id
and a.subject = m.subject;
select count(*) from student_table;
