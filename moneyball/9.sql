--write a SQL query to find the 5 lowest paying teams (by average salary) in 2001.

--Round the average salary column to two decimal places and call it “average salary”.
--Sort the teams by average salary, least to greatest.
--Your query should return a table with two columns, one for the teams’ names and one for their average salary.

--select Round(AVG(salaries.salary),2) as "Average salary", teams.name, salaries.year
--from salaries
--Join teams
--on salaries.team_id = teams.id
--where salaries.year = '2001'
--group by teams.name, salaries.year
--order by "Average salary" asc
--limit 5;


select teams.name, Round(AVG(salaries.salary),2) as "Average salary"
from salaries
Join teams
on salaries.team_id = teams.id
where salaries.year = 2001
group by teams.name
order by "Average salary" asc
limit 5;

