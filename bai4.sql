create table orders (
	order_id serial primary key,
	product_id int references products(product_id),
	quantity int,
	total_amount numeric
);

create or replace function f_calculate_amount()
returns trigger as $$
begin 
	update orders 
	set total_amount = new.quantity *  100000 
	where order_id = new.order_id;
	return new;
end;
$$ language plpgsql;

create trigger trigger_calculate_amount 
after insert on orders 
for each row
execute function f_calculate_amount();


insert into orders(product_id,quantity,total_amount)
values (1,4,0);
select * from orders;