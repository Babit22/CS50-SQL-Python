select districts.id, districts.name, staff_evaluations.exemplary, staff_evaluations.evaluated
from staff_evaluations
left join districts
on staff_evaluations.district_id = districts.id
order by staff_evaluations.exemplary desc
limit 20;

