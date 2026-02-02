CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    quantity INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO orders (customer_name, quantity) VALUES
('Alice', 3),
('Bob', 7),
('Charlie', 10);
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- Đếm số đơn hàng có quantity > 5
SELECT COUNT(*) FROM orders WHERE quantity > 5;
-- Giữ transaction mở, chưa commit

BEGIN;
INSERT INTO orders (customer_name, quantity)
VALUES ('David', 8);
COMMIT;

-- Đếm lại số đơn hàng có quantity > 5
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;


BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
-- Session B thêm đơn hàng mới
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;


