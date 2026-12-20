select s.id as student_id, s.name as student_name, g.title as group_name
from students s
left join study_groups g on s.group_id = g.id
order by s.id;