
CREATE DATABASE IF NOT EXISTS BD03_Exercise2;
USE BD03_Exercise2;

CREATE TABLE PLAYER (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255),
    is_subscribed BOOLEAN,
    last_login DATE
);

CREATE TABLE RACE (
    name VARCHAR(100) PRIMARY KEY
);

CREATE TABLE GAME_CHARACTER (
    character_id INT PRIMARY KEY,
    name VARCHAR(100),
    height DECIMAL(5,2),
    weight DECIMAL(5,2),
    gender VARCHAR(30),
    level INT,
    health INT,
    mana INT,
    experience INT,
    username VARCHAR(50) NOT NULL,
    race_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (username) REFERENCES PLAYER(username),
    FOREIGN KEY (race_name) REFERENCES RACE(name)
);

CREATE TABLE QUEST (
    quest_id INT PRIMARY KEY,
    description TEXT,
    gold_reward INT,
    experience_reward INT
);

CREATE TABLE ITEM (
    item_id INT PRIMARY KEY,
    name VARCHAR(100),
    weight DECIMAL(5,2),
    type VARCHAR(100)
);

CREATE TABLE CHARACTER_QUEST (
    character_id INT,
    quest_id INT,
    PRIMARY KEY (character_id, quest_id),
    FOREIGN KEY (character_id) REFERENCES GAME_CHARACTER(character_id),
    FOREIGN KEY (quest_id) REFERENCES QUEST(quest_id)
);

CREATE TABLE QUEST_ITEM (
    quest_id INT,
    item_id INT,
    PRIMARY KEY (quest_id, item_id),
    FOREIGN KEY (quest_id) REFERENCES QUEST(quest_id),
    FOREIGN KEY (item_id) REFERENCES ITEM(item_id)
);
