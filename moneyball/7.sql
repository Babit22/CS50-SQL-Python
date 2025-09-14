--write a SQL query to find the name of the player who’s been paid the highest salary, of all time, in Major League Baseball.
--Your query should return a table with two columns, one for the player’s first name and one for their last name.

Select players.first_name, players.last_name
from salaries
Left join players
on salaries.player_id = players.id
order by salary desc
limit 1;
