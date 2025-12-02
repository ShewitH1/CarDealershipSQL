use cardealership;
-- table 1 - dealerships

create table dealerships (
	dealership_id INT auto_increment,
    name varchar(50),
    address varchar(50),
    phone varchar(12),
    primary key (dealership_id)
);


-- table 2 - vehicles
CREATE TABLE vehicles (
    vin_id VARCHAR(17),            -- vehicle identification number (PK)
    make VARCHAR(50),
    model VARCHAR(50),
    year INT,
    price DECIMAL(10,2),
    sold BOOLEAN DEFAULT FALSE, -- TRUE = sold, FALSE = available
    PRIMARY KEY (vin_id)
);


-- table 3 - inventory - inventory (track which dealership has the vehicle)
create table inventory(
	dealership_id int, 
    vin varchar(17),
    primary key (dealership_id, vin),
    -- the value in inventory.dealership_id must exist in dealership(dealership_id)
    foreign key (dealership_id) references dealerships(dealership_id),
    foreign key (vin) references vehicles(vin_id) 
);


-- table 4 - sales_contracts - id should be auto-incremented - use a foreign key (VIN) to link to the vehicle
CREATE TABLE sales_contracts (
    id INT AUTO_INCREMENT,
    vin VARCHAR(17),
    sale_price DECIMAL(10,2),
    sale_date DATE,
    customer_name VARCHAR(100),
    PRIMARY KEY (id),
    FOREIGN KEY (vin) REFERENCES vehicles(vin_id)
);


-- table 5 - lease_contracts (optional)