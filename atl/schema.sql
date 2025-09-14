create table "Passengers" (
    "id" Integer,
    "first_name" text NOT NULL,
    "last_name" text NOT NULL,
    "Age" Integer NOT NULL,
    Primary Key ("id")
);

create table "airlines"(
    "airline_id" integer not null,
    "name" text not null,
    "concourse" text check("concourse" in ('A','B','C','D','E','F','T'))
);

create table "flights"(
    "flight_id" integer not null,
    "flight_number" integer not null,
    "airline_id" integer not null,
    "departure_airport" text not null,
    "destination_airport" text not null,
    "departure_datetime" datetime not null,
    "arrival_datetime" datetime not null,
    Primary key ("flight_id")
    Foreign key ("airline_id") references "airlines"("airline_id")

);

create table "Check_ins"(
    "checkin_id" Integer not null,
    "date_time" numeric not null default "current_timestamp",
    "passenger_id" integer not null,
    "flights_id" integer not null,
    Primary Key ("checkin_id")
    Foreign Key ("passenger_id") references "Passengers"("id")
    Foreign key ("flights_id") references "flights"("flight_id")

);
