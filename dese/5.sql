---SQL query to find cities with 3 or fewer public schools.
---Your query should return the names of the cities and the number of public schools within them,
---ordered from greatest number of public schools to least.
--If two cities have the same number of public schools, order them alphabetically.

--SELECT
--city,
--  COUNT(CASE WHEN type = 'Public School' THEN 1 END) AS "number of public schools"
--FROM schoolsGROUP BY cityHAVING COUNT(CASE WHEN type = 'Public School' THEN 1 END) <= 3ORDER BY "number of public schools" DESC, city ASC;


SELECT s.city, COUNT(*) FROM schools s
WHERE s.type = 'Public School'
GROUP BY s.city
HAVING COUNT(*) <=3
ORDER BY 2 DESC, s.city ASC;

---select "city",count(CASE WHEN type = 'Public School' then 1 END) as "Num_schools"
---from "schools"
---group by "city"
---having count(CASE WHEN type = 'Public School' then 1 END) <= 3
---order by "Num_schools" Desc,
---"city" asc
---;
