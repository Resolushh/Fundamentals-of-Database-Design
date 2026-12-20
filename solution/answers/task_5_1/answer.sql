select s.id as student_id, s.name as student_name, e.course_id
from students s
left join enrollments e on e.student_id = s.id and e.status = 'active'
order by s.id, e.course_id nulls last;