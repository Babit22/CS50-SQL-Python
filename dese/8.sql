---display the names of all school districts and the number of pupils enrolled in each

--select districts.name, expenditures.pupils
--from districts
--left join expenditures
--on districts.id = expenditures.district_id

select districts.name, expenditures.pupils
from expenditures
left join districts
on expenditures.district_id = districts.id
;
