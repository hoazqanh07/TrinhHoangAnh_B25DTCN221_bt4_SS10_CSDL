DROP DATABASE IF EXISTS DrugDB;
CREATE DATABASE DrugDB;
USE DrugDB;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-01-01', 100),
('Paracetamol', 'B002', '2025-12-01', 200),
('Aspirin', 'B003', '2025-11-01', 150),
('Aspirin', 'B004', '2026-05-01', 300),
('Amoxicillin', 'B005', '2025-10-01', 120);

-- KHÔNG CÓ INDEX 
EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date <= '2025-12-31';

-- ======================
-- 4. INDEX RIÊNG LẺ (2 index)
-- ======================
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date <= '2025-12-31';


-- COMPOSITE INDEX (QUAN TRỌNG)
CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date <= '2025-12-31';

-- TEST LIKE (BỊ CHẬM)
EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';