create table accounts (
	account_id serial primary key,
	account_name varchar(50),
	balance numeric 
);

insert into accounts (account_name ,balance) values('lam', 10000);
insert into accounts (account_name ,balance) values('son', 15000);

BEGIN;

-- Kiểm tra số dư
SELECT balance FROM accounts WHERE account_name = 'lam';

-- Trừ tiền người gửi
UPDATE accounts
SET balance = balance - 200
WHERE account_name = 'lam'
AND balance >= 200;

-- Cộng tiền người nhận
UPDATE accounts
SET balance = balance + 200
WHERE account_name = 'son';

COMMIT;


BEGIN;

-- Trừ tiền (không thỏa điều kiện)
UPDATE accounts
SET balance = balance - 5000
WHERE account_name = 'lam'
AND balance >= 5000;

-- Kiểm tra số dòng bị ảnh hưởng
-- Nếu không có dòng nào bị update → rollback
ROLLBACK;