
-- *** The Lost Letter ***
--- Identify package ID
Select "address", "type"
from "addresses"
where "id" =(
    Select "address_id"
    from "scans"
    where "action" like "drop"
    and "package_id" like(
        Select "id"
        from "packages"
        where "from_address_id" = (
            Select "id" from "addresses"
            where "address" like "900 Somerville Avenue"
            and "type" like "residential"
            and "contents" like "%congratulat%"
            )));


-- *** The Devious Delivery ***
-- Identify contents of the delivery--
Select "id", "contents", "to_address_id"
from "packages"
where "from_address_id" is Null;

-- identify the address type where Devious Delivery end up

Select "address", "type"
from "addresses"
where "id" =(
    Select "address_id"
    from "scans"
    where "action" = "Drop"
    and "package_id" = (
        Select "id"
        from "packages"
        where "from_address_id" is null)


        );


-- *** The Forgotten Gift ***

--- contents of the forgotten gift
select "contents"
from "packages"
where "from_address_id" = (
    select "id"
    from "addresses"
    where "address" = "109 Tileston Street")
and "to_address_id" = (
    select "id"
    from "addresses"
    where "address" = "728 Maple Place"
);


--- who has the forgotten gift

select "name"
from "scans"
Join "drivers" on "scans"."driver_id" = "drivers"."id"
Join "addresses" on "scans"."address_id"= "addresses"."id"
where "package_id" = (
        select "id"
        from "packages"
        where "from_address_id" = (
            select "id"
            from "addresses"
            where "address" = '109 Tileston Street')
        and "to_address_id" = (
            select "id"
            from "addresses"
            where "address" = '728 Maple Place')
    )
Order by "timestamp" desc
Limit 1
;


