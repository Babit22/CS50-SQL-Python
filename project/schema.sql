-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

--- create a table which holds records of all free services provided by a dealer to customers

sqlite3 service_auditFy25.db;

create table FSC(
    "Job_card" Int NOT NULL,
    "zone" text NOT NULL,
    "Org" text not null,
    "Model" text not null,
    "VIN" Text not null,
    "VIN_sale" date not null,
    "service_type" text not null check ("service_type" in ('FSC1', 'FSC2', 'FSC3', 'FSC4', 'FSC5')),
    "JC_Open" date not null,
    "JC_Close" date not null,
    "Odometer" int not null,
    "Amount" Numeric not null
);

create table FSC_category (
    "model" text not null,
    "category" text not null check(lower("category") in ('old','new','highcc')),
    "VIN_cutoff" date
);

create table FSC_scheme (
    "category" text not null check(lower("category") in ('old','new','highcc')),
    "service_type" text not null check("service_type" in ('FSC1','FSC2','FSC3', 'FSC4','FSC5')),
    "KMlimit" Integer not null,
    "Daylimit" Integer not null
);

CREATE INDEX idx_fsc_jc_open ON FSC(JC_open);
