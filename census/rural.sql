create VIEW "rural" AS
select * from census
where locality like "%Rural%";
