CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR NOT NULL
);

INSERT INTO orders VALUES
    (101, 1, 100.00, 'completed'),
    (102, 1,  50.00, 'cancelled'),
    (103, 2, 200.00, 'completed'),
    (104, 3, 400.00, 'completed');
