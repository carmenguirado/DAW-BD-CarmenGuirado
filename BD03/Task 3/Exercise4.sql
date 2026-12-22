
CREATE DATABASE IF NOT EXISTS BD03_Exercise4;
USE BD03_Exercise4;

CREATE TABLE CITY (
    city_code INT PRIMARY KEY,
    city_name VARCHAR(100)
);

CREATE TABLE VENDOR (
    vendor_id INT PRIMARY KEY,
    name_vendor VARCHAR(100),
    address_vendor VARCHAR(200),
    city_code_vendor INT,
    FOREIGN KEY (city_code_vendor) REFERENCES CITY(city_code)
);

CREATE TABLE ORGANIZATION (
    org_id INT PRIMARY KEY,
    name_org VARCHAR(100),
    address_org VARCHAR(200),
    city_code_org INT,
    FOREIGN KEY (city_code_org) REFERENCES CITY(city_code)
);

CREATE TABLE VENDOR_ORGANIZATION (
    vendor_id INT,
    season_org INT,
    org_id INT,
    PRIMARY KEY (vendor_id, season_org),
    FOREIGN KEY (vendor_id) REFERENCES VENDOR(vendor_id),
    FOREIGN KEY (org_id) REFERENCES ORGANIZATION(org_id)
);

CREATE TABLE PRODUCT_OFFERING (
    vendor_id INT,
    product_type VARCHAR(100),
    start_date_prod DATE,
    end_date_prod DATE,
    PRIMARY KEY (vendor_id, product_type),
    FOREIGN KEY (vendor_id) REFERENCES VENDOR(vendor_id)
);

CREATE TABLE VENDOR_SEASON_PRODUCT (
    vendor_id INT,
    season_org INT,
    product_type VARCHAR(100),
    PRIMARY KEY (vendor_id, season_org, product_type),
    FOREIGN KEY (vendor_id, season_org)
        REFERENCES VENDOR_ORGANIZATION(vendor_id, season_org),
    FOREIGN KEY (vendor_id, product_type)
        REFERENCES PRODUCT_OFFERING(vendor_id, product_type)
);
