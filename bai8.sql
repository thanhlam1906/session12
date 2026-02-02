-- Tạo bảng accounts
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance INT
);
drop table accounts 
INSERT INTO accounts (account_name, balance) VALUES ('Alice', 1000);

-- Session A
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT balance FROM accounts WHERE account_id = 1;

-- (Giữ transaction mở, chưa commit)

-- Session B
BEGIN;
UPDATE accounts SET balance = balance + 500 WHERE account_id = 1;
COMMIT;

-- Quay lại Session A
SELECT balance FROM accounts WHERE account_id = 1;
COMMIT;


-- Với READ COMMITTED: lần đọc thứ hai trong Session A sẽ thấy số dư mới (hiện tượng Non-Repeatable Read).
-- Với REPEATABLE READ: lần đọc thứ hai trong Session A vẫn thấy số dư cũ, tránh được Non-Repeatable Read.
