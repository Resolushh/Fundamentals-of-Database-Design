select g.id as group_id, g.title as group_name,
       s.id as student_id, s.name as student_name
from study_groups g
full join students s on s.group_id = g.id
order by g.id nulls last, s.id nulls last;