CREATE DATABASE `Linkedin`;

USE `Linkedin`;


create table `username` (
    `user_id` INT AUTO_INCREMENT,
    `first_name` VARCHAR(32) not null,
    `last_name` VARCHAR(32) not null,
    `username` VARCHAR(32) not null UNIQUE,
    `password` varchar(32) not null UNIQUE,
    Primary key (`user_id`)
);

create table `schools` (
    `school_id` INT AUTO_INCREMENT,
    `school_name` VARCHAR(32),
    `type` ENUM('Elementary School', 'Middle School', 'High School', 'Lower School', 'Upper School', 'College','University' ),
    `location` VARCHAR(300),
    `Founding year` YEAR,
    Primary key (`school_id`)
);


create table `companies` (
    `company_id` INT AUTO_INCREMENT,
    `company_name` VARCHAR(32),
    `Industry` ENUM ('Education', 'Technology','Finance'),
    `location` VARCHAR(32),
    Primary key (`company_id`)
);

create table `connections with people`(
    `connection_id` INT AUTO_INCREMENT,
    `user_id1` INT not null,
    `user_id2` INT not null,
    Primary Key (`connection_id`),
    Foreign key (`user_id1`) references `username`(`user_id`),
    Foreign key (`user_id2`) references `username`(`user_id`)
);

create table `connections with schools`(
    `user_id` INT,
    `school_id` INT not null,
    `start of affiliation` DATE not null,
    `end of affiliation` DATE,
    `degree` VARCHAR(32) not null,
    Foreign key (`user_id`) references `username`(`user_id`),
    Foreign key (`school_id`) references `schools`(`school_id`)
);


create table `connections with companies`(
    `user_id` INT not null,
    `company_id` INT not null,
    `start of affiliation` DATE not null,
    `end of affiliation` DATE not null,
    `title` VARCHAR(32) not null,
    Foreign key (`user_id`) references `username`(`user_id`),
    Foreign key (`company_id`) references `companies` (`company_id`)
);
