CREATE VIEW "TOTAL" AS
SELECT SUM("families") as "families", SUM("households") as "households",SUM("population") as "population", SUM("male") as "male", SUM("female") as "female"
from census;
