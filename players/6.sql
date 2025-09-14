select debut, first_name, last_name from players
where birth_city like 'Pittsburgh' and birth_state like 'PA'
order by debut desc, first_name asc, last_name asc;
