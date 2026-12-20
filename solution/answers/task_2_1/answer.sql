select s.name as student_name, e.course_id, e.status
from students s
join enrollments e on e.student_id = s.id
order by s.id, e.id;