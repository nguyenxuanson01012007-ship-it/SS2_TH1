CREATE DATABASE Practice1;
USE Practice1;

CREATE TABLE Persons (
     personId INT PRIMARY KEY,
     lastName VARCHAR(255) NOT NULL,
     firstName VARCHAR(255) NOT NULL,
     email VARCHAR(100) NOT NULL UNIQUE,
     address VARCHAR(255) NOT NULL,
     city VARCHAR(255) NOT NULL
);

CREATE TABLE Hobbies (
     id INT PRIMARY KEY,
     name VARCHAR(100) NOT NULL CHECK(LENGTH(name) > 4),
     personId INT,
     FOREIGN KEY (personId) REFERENCES Persons (personId) 
);

ALTER TABLE Persons
ADD COLUMN phone VARCHAR (10) NOT NULL;

ALTER TABLE Persons
DROP COLUMN city;
