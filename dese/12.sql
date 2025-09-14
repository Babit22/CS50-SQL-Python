---SQL query to find public school districts with
--above-average per-pupil expenditures
--and an above-average percentage of teachers rated “exemplary”.
--Your query should return the districts’ names, along with their per-pupil expenditures and percentage of teachers rated exemplary.
--Sort the results first by the percentage of teachers rated exemplary (high to low), then by the per-pupil expenditure (high to low).

--select districts.name, expenditures.per_pupil_expenditure, staff_evaluations.exemplary
--from districts
--join expenditures
--on districts.id = expenditures.district_id
--join staff_evaluations
--on districts.id = staff_evaluations.district_id
--where expenditures.per_pupil_expenditure >
  --  (select AVG(expenditures.per_pupil_expenditure)
--    from expenditures)
--and staff_evaluations.exemplary >
--    (select AVG(staff_evaluations.exemplary)
--    from staff_evaluations)
--order by staff_evaluations.exemplary desc, expenditures.per_pupil_expenditure desc;

SELECT d.name AS "district_name",
       e.per_pupil_expenditure,
       s.exemplary
FROM "districts" AS "d"
         JOIN "expenditures" AS "e" ON d.id = e.district_id
         JOIN "staff_evaluations" AS "s" ON d.id = s.district_id
WHERE d.type = 'Public School District'
  AND e.per_pupil_expenditure > (SELECT AVG("per_pupil_expenditure")
                                 FROM "expenditures")
  AND s.exemplary > (SELECT AVG("exemplary")
                     FROM "staff_evaluations")
ORDER BY s.exemplary DESC,
         e.per_pupil_expenditure DESC;

