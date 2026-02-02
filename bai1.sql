create table customers (
 customer_id serial primary key,
 name varchar(50),
 email varchar(50)
);

create table customer_log (
	log_id serial primary key,
	customer_name varchar(50),
	action_time timestamp
);
-- Tạo TRIGGER để tự động ghi log khi INSERT vào customers
-- Thêm vài bản ghi vào customers và kiểm tra customer_log 
create or replace function f_customer_log()
returns trigger as $$ 
begin 
	insert into customer_log (customer_name, action_time ) 
	values (new.name, current_timestamp);
	return new;
end;
$$ language plpgsql; 

create trigger trg_customer 
after insert on customers 
for each row
execute function f_customer_log();

insert into customers (name, email) values 
('mai thanh lam', 'iluvyou@gmail.com');
select * from customer_log;
