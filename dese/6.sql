---write a SQL query to find the names of schools (public or charter!) that reported a 100% graduation rate.
---select graduation_rates.school_id, schools.name, graduation_rates.graduated from graduation_rates


select schools.name
from graduation_rates
left join schools
on graduation_rates.school_id = schools.id
where graduation_rates.graduated = 100;
