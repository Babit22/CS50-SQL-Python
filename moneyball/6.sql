--write a SQL query to return the top 5 teams, sorted by the total number of hits by players in 2001.

--Call the column representing total hits by players in 2001 “total hits”.
--Sort by total hits, highest to lowest.
--Your query should return two columns, one for the teams’ names and one for their total hits in 2001.


select teams.name, sum(performances.H) as "total hits"
from performances
left join teams
ON performances.team_id = teams.id
WHERE performances.year = '2001'
group by performances.team_id
order by "total hits" DESC
limit 5
;

