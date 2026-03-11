--liquibase formatted sql

--changeset Angelo:1 labels:example-label context:example-context
--comment: example comment
create table person (
    id serial primary key not null,
    name varchar(50) not null,
    address1 varchar(50),
    address2 varchar(50),
    city varchar(30)
)
--rollback DROP TABLE person;

--changeset Angelo:2 labels:example-label context:example-context
--comment: example comment
create table company (
    id serial primary key not null,
    name varchar(50) not null,
    address1 varchar(50),
    address2 varchar(50),
    city varchar(30)
)
--rollback DROP TABLE company;

--changeset Angelo:3 labels:example-label context:example-context
--comment: example comment
alter table person add column country varchar(2)
--rollback ALTER TABLE person DROP COLUMN country;

