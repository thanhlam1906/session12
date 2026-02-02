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
create or replace function f_decrease_stock()
returns trigger as $$
begin

		update products set stock = stock - new.quantity 
		where product_id = new.product_id;
		raise notice 'đã giảm tồn kho '; 

	return new;
end;
$$ 
language plpgsql;

create trigger trigger_decrease_stock
after insert on sales 
for each row
execute function f_decrease_stock();


-- Thêm sản phẩm vào bảng products
INSERT INTO products (name, stock) VALUES ('Laptop', 10);

-- Thêm đơn hàng
INSERT INTO sales (product_id, quantity) VALUES (1, 3);

-- Kiểm tra tồn kho
SELECT * FROM products;
