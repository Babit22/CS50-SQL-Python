---SQL query to display the names of schools, their per-pupil expenditure, and their graduation rate.
---Sort the schools from greatest per-pupil expenditure to least.
---If two schools have the same per-pupil expenditure, sort by school name.


select schools.name as "school_name",expenditures.per_pupil_expenditure, graduation_rates.graduated
from schools
join expenditures
on schools.district_id = expenditures.district_id
join graduation_rates
on schools.id = graduation_rates.school_id
order by expenditures.per_pupil_expenditure desc, schools.name;

--SELECT "schools"."name", "expenditures"."per_pupil_expenditure","graduation_rates"."graduated"
--FROM "schools" JOIN "expenditures" ON "schools"."district_id" = "expenditures"."district_id"
--JOIN "graduation_rates" ON "schools"."id" = "graduation_rates"."school_id"
--ORDER BY "expenditures"."per_pupil_expenditure" DESC , "schools"."name";

--where graduation_rates.graduated is not null

--select schools.name, expenditures.per_pupil_expenditure, graduation_rates.graduated
--from graduated
