---SQL query to find the 10 public school districts with the highest per-pupil expenditures. Your query should return the names of the districts and the per-pupil expenditure for each
select districts.name, expenditures.per_pupil_expenditure
from districts
left join expenditures
on districts.id = expenditures.district_id
where districts.type = 'Public School District'
order by expenditures.per_pupil_expenditure desc
limit 10;


