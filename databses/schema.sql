CREATE DATABASE procurex;

\c procurex;

CREATE TABLE vendors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    contact VARCHAR(100),
    rating INT
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    sku VARCHAR(50),
    category VARCHAR(50),
    price FLOAT,
    stock INT
);

CREATE TABLE purchase_orders (
    id SERIAL PRIMARY KEY,
    ref VARCHAR(50),
    vendor_id INT REFERENCES vendors(id),
    status VARCHAR(20),
    total FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES purchase_orders(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    unit_price FLOAT
);