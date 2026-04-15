create database management;
USE management;

create table PERSONS(
	personId int PRIMARY KEY,
    firstName varchar(255) NOT NULL,
    lastName varchar(255) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    address varchar(255) NOT NULL,
    city varchar(255) NOT NULL
);

create table HOBBY(
	id int PRIMARY KEY,
    name varchar(100) CHECK(length(name) > 4),
    personID int NOT NULL,
    FOREIGN KEY(personID) REFERENCES PERSONS(personID)
);