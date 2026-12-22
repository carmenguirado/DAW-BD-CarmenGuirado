
CREATE DATABASE IF NOT EXISTS BD03_Exercise3;
USE BD03_Exercise3;

CREATE TABLE MANAGER (
    code INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE DEPARTMENT (
    code INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE EMPLOYEE (
    code INT PRIMARY KEY,
    name VARCHAR(100),
    position VARCHAR(100),
    salary INT,
    manager_code INT NOT NULL,
    FOREIGN KEY (manager_code) REFERENCES MANAGER(code)
);

CREATE TABLE PROJECT (
    code INT PRIMARY KEY,
    name VARCHAR(100),
    budget INT,
    manager_code INT NOT NULL,
    department_code INT NOT NULL,
    FOREIGN KEY (manager_code) REFERENCES MANAGER(code),
    FOREIGN KEY (department_code) REFERENCES DEPARTMENT(code)
);

CREATE TABLE works_on (
    employee_code INT,
    project_code INT,
    startDate DATE NOT NULL,
    endDate DATE,
    PRIMARY KEY (employee_code, project_code),
    FOREIGN KEY (employee_code) REFERENCES EMPLOYEE(code),
    FOREIGN KEY (project_code) REFERENCES PROJECT(code)
);
