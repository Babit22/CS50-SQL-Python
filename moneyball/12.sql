WITH top_rbi AS (
select
    players.id,
    salaries.salary / performances.RBI as "dollars per RBI"

from players
Join salaries
    on players.id = salaries.player_id
Join performances
    on players.id = performances.player_id and salaries.year = performances.year

where salaries.year = 2001
and performances.RBI != 0

order by
    "dollars per RBI" asc,
    players.id asc

limit 10),


top_hit AS (

select
    players.id,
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
    players.id asc

limit 10)

select players.first_name, players.last_name from players
where players.id in (
 select id from top_rbi
 intersect
 select id from top_hit
)

;
