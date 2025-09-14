CREATE VIEW frequently_reviewed AS

select "listings"."id", "listings"."property_type", "listings"."host_name", COUNT("reviews"."id") as "Number_of_reviews"
from "Listings"
JOIN "Reviews" ON "listings"."id" = "Reviews"."listing_id"
Group by "listings"."id"
Order by "Number_of_reviews" DESC
limit 100;
