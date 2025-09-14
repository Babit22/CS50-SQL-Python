----find the name (or names) of the school district(s) with the single least number of pupils. Report only the name(s).

select districts.name
from districts
left join expenditures
on districts.id = expenditures.district_id
where expenditures.pupils is not Null
order by expenditures.pupils asc
limit 1;
