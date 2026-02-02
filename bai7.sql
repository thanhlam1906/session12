create table products (
	product_id serial primary key,
	name varchar(50) not null,
	price numeric (10,2) not null,
	stock int  not null 
);
create  table orders(
	order_id serial primary key,
	product_id int references products(product_id),
	quantity int not null,
	total_amount numeric(10,2)
);
create table order_log (
	log_id serial primary key,
	order_id int,
	action_time timestamp 
);

create or replace procedure add_product(
	p_product_id int,
	p_quantity int,
	p_total_amount int
)
language plpgsql
as $$ 
declare 
	v_order_id int;
	v_stock int;
begin 
	SELECT stock INTO v_stock FROM products WHERE product_id = p_product_id; IF NOT FOUND THEN RAISE EXCEPTION 'id không tồn tại %', p_product_id; END IF;
			
	select stock into v_stock from products where product_id = p_product_id;
	if v_stock >= p_quantity then 
		insert into orders (product_id, quantity, total_amount) 
		values (p_product_id, p_quantity,p_total_amount)
		returning order_id into v_order_id;
		
		update products set stock = stock - p_quantity where product_id = p_product_id;
		
		insert into order_log (order_id, action_time) values
		(v_order_id, current_timestamp);
	else 
		raise exception 'hang ton kho không đủ';
	end if;
end;
$$;

call add_product (1,2,4);
