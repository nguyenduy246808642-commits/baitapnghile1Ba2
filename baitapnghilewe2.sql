select c.course_name, t.full_name as teacher_name
from courses c
left join teachers t
on c.teacher_id = t.id;

select *
from students
where year(date_of_birth) = 2005;

select s.full_name, s.id as student_id, e.score
from enrollments e
inner join students s 
on e.student_id = s.id
inner join courses c 
on e.course_id = c.id
where c.course_name = 'lap trinh web'
order by e.score desc;

select 
  s.full_name as student_name,
  c.course_name,
  t.full_name as teacher_name
from enrollments e
inner join students s on e.student_id = s.id
inner join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;