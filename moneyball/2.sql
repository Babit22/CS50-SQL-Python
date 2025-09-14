--write a SQL query to find Cal Ripken Jr.’s salary history.

--Sort by year in descending order.
--Your query should return a table with two columns, one for year and one for salary.

select salaries.year, salaries.salary
from salaries
where salaries.player_id = (
    select players.id from players
    where players.first_name = 'Cal'
    and players.last_name = 'Ripken'
)

order by year DESC;
