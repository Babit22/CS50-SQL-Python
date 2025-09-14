--write a SQL query to find Ken Griffey Jr.’s home run history.

--Sort by year in descending order.
--Note that there may be two players with the name “Ken Griffey.” This Ken Griffey was born in 1969.
--Your query should return a table with two columns, one for year and one for home runs.

select year, HR
from performances
where player_id = (
    select id from players
    where first_name = 'Ken'
    and last_name = 'Griffey'
    and birth_year = '1969'
)
order by year desc;

