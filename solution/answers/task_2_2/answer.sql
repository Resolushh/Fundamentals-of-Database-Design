select s.name as student_name, c.title as course_name
from students s
join enrollments e on e.student_id = s.id
join courses c on c.id = e.course_id
where c.title = 'PostgreSQL' and e.status = 'active'
order by s.id, e.id;