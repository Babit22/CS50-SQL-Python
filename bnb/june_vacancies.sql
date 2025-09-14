create view "june_vacancies" as

select "listings"."id", "listings"."property_type", "listings"."host_name", COUNT("availabilities"."id") as "Available days in June"
from "Listings"
JOIN "Availabilities" ON "Listings"."id" = "Availabilities"."Listing_id"
WHERE "availabilities"."available" = "TRUE"
AND "DATE" >= '2023-06-01'
AND "DATE" <= '2023-06-30'
GROUP BY "listings"."id"
;



