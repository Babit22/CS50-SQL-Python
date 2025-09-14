create table "ingredients"(
    "id" integer not null,
    "ingredient_name" text not null,
    "price per unit" integer not null,
    Primary key ("id")
);

create table "donuts"(
    "donut_id" integer not null,
    "donut_name" text not null,
    "Gluten_free" boolean not null,
    "Donut_Price" integer not null,
    Primary Key ("donut_id")
);

create table "donut_ingredients"(
    "donut_id" integer not null,
    "ingredient_id" integer not null,
    Foreign key ("donut_id") references "donuts"("donut_id"),
    Foreign key ("ingredient_id") references "ingredients"("id")
);

create table "customers"(
    "customer_id" integer,
    "first_name" text not null,
    "last_name" text not null,
    "order_id" integer not null,
    Primary Key ("customer_id")
    Foreign key ("order_id") references "online_orders"("order_number")
);

create table "online_orders"(
    "order_number" integer not null,
    "donuts_id" integer not null,
    "customer_id" text not null,
    Foreign key ("donuts_id") references "donuts" ("donuts"),
    Foreign key ("customer_id") references "customers"("customer_id")
);
