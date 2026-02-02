create table products (
	product_id serial primary key,
	name varchar(50),
	stock int 
);

create table sales (
	sale_id serial primary key,
	product_id int references products(product_id),
	quantity int
);

create or replace function f_check_stock()
returns trigger as $$ 
declare v_stock int; 
begin 

	select stock into v_stock from products 
	where product_id = new.product_id;

	if not found then
		raise exception 'san pham khong ton tai';
	end if;
	if v_stock < new.quantity then
		raise exception 'ton kho khong du';
	end if;
	return null;
end;
$$ language plpgsql;

create trigger trigger_check_stock
before insert on sales
for each row
execute function f_check_stock();

insert into products (name, stock) values
	('sua ong tho', 10);
insert into sales (product_id, quantity) values
(1, 7);

		
