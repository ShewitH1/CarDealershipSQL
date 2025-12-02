-- Table 1: dealerships
INSERT INTO dealerships (name, address, phone) VALUES
('AutoNation Charlotte', '123 Main St', '7045551000'),
('Queen City Motors', '456 Oak Ave', '7045552222'),
('Urban Auto Mall', '789 Pine Rd', '7045553333');

-- Table 2: vehicles
INSERT INTO vehicles (vin_id, make, model, year, price, sold) VALUES
('1HGCM82633A004352', 'Honda', 'Accord', 2020, 18500.00, FALSE),
('2T1BURHE5JC073845', 'Toyota', 'Corolla', 2019, 15000.00, FALSE),
('1FADP3F20EL123456', 'Ford', 'Focus', 2018, 9800.00, FALSE),
('3FA6P0HD9JR200582', 'Ford', 'Fusion', 2021, 22000.00, TRUE),
('5YJ3E1EA7JF000999', 'Tesla', 'Model 3', 2023, 38999.00, FALSE);


-- Table 3: inventory
INSERT INTO inventory (dealership_id, vin) VALUES
(1, '1HGCM82633A004352'),
(1, '2T1BURHE5JC073845'),
(2, '1FADP3F20EL123456'),
(2, '3FA6P0HD9JR200582'),
(3, '5YJ3E1EA7JF000999');


-- table 4: sales_contracts
INSERT INTO sales_contracts (vin, sale_price, sale_date, customer_name) VALUES
('3FA6P0HD9JR200582', 21000.00, '2024-02-10', 'John Doe'),
('1HGCM82633A004352', 18000.00, '2024-03-05', 'Sarah Miller');



