select g.id as group_id, g.title as group_name, s.name as student_name
from students s
right join study_groups g on s.group_id = g.id
order by g.id, s.id nulls last;