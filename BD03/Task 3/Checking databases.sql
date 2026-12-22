SHOW DATABASES;
USE BD03_Exercise1;
SHOW TABLES;

USE BD03_Exercise2;
SHOW TABLES;

USE BD03_Exercise3;
SHOW TABLES;

USE BD03_Exercise4;
SHOW TABLES;
SELECT
    TABLE_SCHEMA AS Base_de_datos,
    COUNT(*) AS Numero_de_tablas
FROM information_schema.tables
WHERE TABLE_SCHEMA IN (
    'BD03_Exercise1',
    'BD03_Exercise2',
    'BD03_Exercise3',
    'BD03_Exercise4'
)
GROUP BY TABLE_SCHEMA;