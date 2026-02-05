CREATE OR REPLACE TABLE orders (
    order_id        INT,
    customer_id     INT,
    order_date      DATE,
    order_status    STRING,
    payment_method  STRING,
    order_amount    NUMBER(10,2),
    city            STRING
);

INSERT INTO orders VALUES
(1, 101, '2025-01-05', 'PLACED',    'CARD',    2500.00, 'Bangalore'),
(2, 102, '2025-01-06', 'DELIVERED', 'UPI',     1800.50, 'Chennai'),
(3, 103, '2025-01-06', 'CANCELLED', 'CARD',     999.00, 'Hyderabad'),
(4, 104, '2025-01-07', 'DELIVERED', 'NETBANK', 3200.75, 'Mumbai'),
(5, 105, '2025-01-07', 'PLACED',    'UPI',     1500.00, 'Pune'),
(6, 101, '2025-01-08', 'DELIVERED', 'CARD',    2750.25, 'Bangalore'),
(7, 106, '2025-01-08', 'RETURNED',  'COD',     4200.00, 'Delhi'),
(8, 107, '2025-01-09', 'DELIVERED', 'UPI',     3600.00, 'Kolkata'),
(9, 108, '2025-01-09', 'PLACED',    'CARD',     850.00, 'Coimbatore'),
(10,109, '2025-01-10', 'DELIVERED', 'NETBANK', 5400.00, 'Bangalore'),

(11,110, '2025-01-10', 'DELIVERED', 'UPI',     2300.00, 'Mysore'),
(12,111, '2025-01-11', 'CANCELLED', 'CARD',    1200.00, 'Chennai'),
(13,112, '2025-01-11', 'PLACED',    'UPI',     4100.00, 'Trichy'),
(14,113, '2025-01-12', 'DELIVERED', 'COD',     1999.99, 'Madurai'),
(15,114, '2025-01-12', 'DELIVERED', 'CARD',    6700.00, 'Salem'),
(16,115, '2025-01-13', 'RETURNED',  'UPI',     3100.00, 'Erode'),
(17,101, '2025-01-13', 'DELIVERED', 'CARD',     999.99, 'Bangalore'),
(18,116, '2025-01-14', 'PLACED',    'NETBANK', 2800.00, 'Vellore'),
(19,117, '2025-01-14', 'DELIVERED', 'UPI',     3500.00, 'Tirupati'),
(20,118, '2025-01-15', 'DELIVERED', 'CARD',    4600.00, 'Vizag');