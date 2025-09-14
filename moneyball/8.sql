--write a SQL query to find the 2001 salary of the player who hit the most home runs in 2001.
--Your query should return a table with one column, the salary of the player.

--select performances.player_id, performances.HR, performances.year, salaries.team_id, salaries.salary, salaries.year

select salaries.salary
from performances
left join salaries
on performances.player_id = salaries.player_id
where performances.year = '2001'
and salaries.year = '2001'
order by performances.HR Desc
limit 1;
