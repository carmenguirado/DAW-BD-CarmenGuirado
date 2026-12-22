
CREATE DATABASE IF NOT EXISTS BD03_Exercise1;
USE BD03_Exercise1;

CREATE TABLE GENRE (
    genre_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE EXPERIENCE_LEVEL (
    level_id INT PRIMARY KEY,
    salary DECIMAL(10,2)
);

CREATE TABLE VENUE (
    venue_id INT PRIMARY KEY,
    name VARCHAR(100),
    capacity INT,
    type VARCHAR(20)
);

CREATE TABLE ASSOCIATION (
    association_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE MUSICIAN (
    DNI VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(150),
    birth_date DATE,
    genre_id INT NOT NULL,
    level_id INT NOT NULL,
    FOREIGN KEY (genre_id) REFERENCES GENRE(genre_id),
    FOREIGN KEY (level_id) REFERENCES EXPERIENCE_LEVEL(level_id)
);

CREATE TABLE CONCERT (
    concert_code INT PRIMARY KEY,
    name VARCHAR(150),
    date DATE,
    duration INT,
    venue_id INT NOT NULL,
    FOREIGN KEY (venue_id) REFERENCES VENUE(venue_id)
);

CREATE TABLE MUSICIAN_ASSOCIATION (
    DNI VARCHAR(20),
    association_id INT,
    PRIMARY KEY (DNI, association_id),
    FOREIGN KEY (DNI) REFERENCES MUSICIAN(DNI),
    FOREIGN KEY (association_id) REFERENCES ASSOCIATION(association_id)
);

CREATE TABLE ASSOCIATION_CONCERT (
    association_id INT,
    concert_code INT,
    PRIMARY KEY (association_id, concert_code),
    FOREIGN KEY (association_id) REFERENCES ASSOCIATION(association_id),
    FOREIGN KEY (concert_code) REFERENCES CONCERT(concert_code)
);

CREATE TABLE PARTICIPATION (
    DNI VARCHAR(20),
    concert_code INT,
    instrument_role VARCHAR(100),
    points INT,
    PRIMARY KEY (DNI, concert_code),
    FOREIGN KEY (DNI) REFERENCES MUSICIAN(DNI),
    FOREIGN KEY (concert_code) REFERENCES CONCERT(concert_code)
);
