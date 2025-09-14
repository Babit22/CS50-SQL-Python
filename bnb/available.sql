CREATE VIEW available AS

select "listings"."id", "listings"."property_type", "listings"."host_name", "availabilities"."date"
from listings
JOIN "availabilities" ON "listings"."id" = "availabilities"."listing_id"
where "availabilities"."available" = "TRUE";

