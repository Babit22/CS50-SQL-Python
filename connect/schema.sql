create table "username" (
    "user_id" integer not null,
    "first_name" text not null,
    "last_name" text not null,
    "username" varchar not null,
    "password" varchar not null,
    Primary key ("user_id")
);

create table "schools" (
    "school_id" integer not null,
    "school_name" text,
    "type" text not null check ("type" in ('Elementary School', 'Middle School', 'High School', 'Lower School', 'Upper School', 'College','University' )),
    "location" text,
    "Founding year" numeric,
    Primary key ("school_id")
);


create table "companies" (
    "company_id" integer not null,
    "company_name" text,
    "Industry" text not null check ("Industry" in ('Education', 'Technology','Finance')),
    "location" text,
    Primary key ("company_id")
);

create table "connections with people"(
    "connection_id" integer,
    "user_id1" integer not null,
    "user_id2" integer not null,
    Primary Key ("connection_id"),
    Foreign key ("user_id1") references "username"("user_id"),
    Foreign key ("user_id2") references "username"("user_id")
);

create table "connections with schools"(
    "user_id" integer not null,
    "school_id" integer not null,
    "start of affiliation" datetime not null,
    "end of affiliation" datetime,
    "degree" text not null,
    Foreign key ("user_id") references "usernames"("user_id")
    Foreign key ("school_id") references "schools" ("school_id")
);


create table "connections with companies"(
    "user_id" integer not null,
    "company_id" integer not null,
    "start of affiliation" datetime not null,
    "end of affiliation" datetime not null,
    "title" text not null,
    Foreign key ("user_id") references "usernames"("user_id")
    Foreign key ("company_id") references "companies" ("company_id")
);
