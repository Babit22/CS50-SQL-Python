select
    players.first_name,
    players.last_name,
    salaries.salary / performances.H as "dollars per hit"

from players
Join salaries
    on players.id = salaries.player_id
Join performances
    on players.id = performances.player_id and salaries.year = performances.year

where salaries.year = 2001
and performances.H != 0

order by
    "dollars per hit" asc,
    players.first_name,
    players.last_name

limit 10
;



