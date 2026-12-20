select g.id as group_id, g.title as group_name
from study_groups g
left join students s on s.group_id = g.id
where s.id is null
order by g.id;