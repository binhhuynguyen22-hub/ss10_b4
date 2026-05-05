CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

DELIMITER //

CREATE PROCEDURE SeedInventory()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 200000 DO
        INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
        VALUES (
            CONCAT('Drug_', FLOOR(RAND()*1000)),
            CONCAT('B', i),
            DATE_ADD('2025-01-01', INTERVAL FLOOR(RAND()*365) DAY),
            FLOOR(RAND()*1000)
        );
        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL SeedInventory();

SET profiling = 1;

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

SHOW PROFILES;

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

CREATE INDEX idx_drug ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

SHOW PROFILES;

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

DROP INDEX idx_drug ON Pharmacy_Inventory;
DROP INDEX idx_expiry ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

SHOW PROFILES;

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Drug_10'
AND Expiry_Date = '2025-06-01';

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%10%';

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Drug_10%';

ALTER TABLE Pharmacy_Inventory 
ADD FULLTEXT INDEX idx_fulltext_drug (Drug_Name);

SELECT * 
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('Drug 10');