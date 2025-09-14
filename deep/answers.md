# From the Deep

In this problem, you'll write freeform responses to the questions provided in the specification.

## Random Partitioning

Not to use: Because this will lead to increased effort in searching the observations
To use: Because it will lead to more even distribution of size as obsrvations are concentrated to some specific time intervals

## Partitioning by Hour

Adopt this: Easier in search and retrieving the data
Not adopt this: Heavier in storage as not equaly distributed

## Partitioning by Hash Value

Adopt this: The researcher will need to run query on multiple boats
Not adopt this: It is possible to know the hash value of a specific timestamp, which can tell the researcher where to run the query. Also, observations will be evenly distributed.
