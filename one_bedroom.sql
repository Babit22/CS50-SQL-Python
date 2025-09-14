Create view "one_bedrooms" AS

select "id", "property_type", "host_name", "accomodates" from listings
where "bedrooms" = 1
;




