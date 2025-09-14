.nullvalue ""
.mode csv
.import meteorites.csv  temp

create table "meteorites"(
    "id" integer,
   "nametype" text,
   "name" text,
   "class" text,
   "mass" Numeric,
   "discovery" text check ("discovery" in ('Fell','Found')),
   "year" numeric,
   "lat" Numeric,
   "long" Numeric
);


Insert into "meteorites" ("id", "name", "class", "mass", "discovery", "year", "lat", "long", "nametype")
select
    NULLIF(trim("id"), ""),
    NULLif(trim("name"), ""),
    NULLIF(trim("class"), ""),
    NULLIF(trim("mass"),""),
    Case
        when trim("discovery") in ('Fell','Found') then "discovery"
        else null
    end,
    NULLif(trim("year"),""),
    NUllIF(trim("lat"),""),
    NULLIF(trim("long"),""),
    NULLIF(trim("nametype"), "")
from temp;


update "meteorites"
    set
    "mass" = Round("mass",2),
    "lat" = Round("lat",2),
    "long" = Round("long",2);

delete from meteorites where nametype = 'Relict';

create table meteorites_ordered As
select ROW_NUMBER() over (order by year ASC, name ASC) as id,
    name,
    class,
    mass,
    discovery,
    year,
    lat,
    long,
    nametype
from meteorites;

drop table meteorites;
alter table "meteorites_ordered" rename to "meteorites";
drop table temp;
alter table meteorites drop column nametype;
