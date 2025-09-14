--- names of schools (public or charter!) in the Cambridge school district.
select schools.name
from schools
left join districts
ON schools.district_id = districts.id
where districts.name = 'Cambridge'
;

