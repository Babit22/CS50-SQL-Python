select first_name as 'Oldest Players from USA by Order' from players
where birth_country like 'USA' and bats like 'L'
order by debut asc;
