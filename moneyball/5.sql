--write a SQL query to find all teams that Satchel Paige played for.
--Your query should return a table with a single column, one for the name of the teams.

select teams.name from teams
where teams.id IN (
    select performances.team_id from performances
    where performances.player_id = (
        select players.id from players
        where players.first_name = 'Satchel'
        and players.last_name = 'Paige'

    )
);
