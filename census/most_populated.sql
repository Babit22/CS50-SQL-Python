CREATE VIEW "MOST_POPULATED" AS
SELECT "district", SUM("families"), SUM("households"),SUM("population"), SUM("male"), SUM("female")
from census
GROUP BY "district"
ORDER BY 4 DESC
;

