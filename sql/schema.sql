CREATE TABLE sales (
    order_id INTEGER PRIMARY KEY,
    product TEXT,
    category TEXT,
    region TEXT,
    quantity INTEGER,
    price REAL,
    date TEXT
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    region TEXT
);

INSERT INTO customers VALUES
(1, 'Alice', 'North'),
(2, 'Bob', 'South'),
(3, 'Charlie', 'East'),
(4, 'Diana', 'West');