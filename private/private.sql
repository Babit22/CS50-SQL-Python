create table triplets (
    "1" integer,
    "2" integer,
    "3" integer
);

insert into triplets("1","2","3")
values
    (14,98,4),
    (114,3,5),
    (618,72,9),
    (630,7,3),
    (932,12,5),
    (2230,50,7),
    (2346,44,10),
    (3041,14,5)
;

Create VIEW
    Message AS
Select substr ("sentences"."sentence", "triplets"."2", "triplets"."3" ) as "phrase"
from "sentences"
Join "triplets" ON "sentences"."id" = "triplets"."1";

