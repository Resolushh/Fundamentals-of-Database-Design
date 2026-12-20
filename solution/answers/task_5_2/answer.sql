select s.id as student_id, s.name as student_name, count(e.id) as active_count
from students s
left join enrollments e on e.student_id = s.id and e.status = 'active'
group by s.id, s.name
order by s.id;