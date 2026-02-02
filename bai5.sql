create table employees(
	id serial primary key,
	name varchar(50),
	position varchar(50),
	salary int
);
create table employees_log (
	log_id serial primary key,
	employee_id int,
	operation varchar(50),
	old_data text,
	new_data text,
	change_time timestamp default current_timestamp
);

create or replace function f_employee_log()
returns trigger as $$ 
begin

	if tg_op = 'INSERT' then 
		insert into employees_log(employee_id, operation, old_data, new_data, change_time)
		values (new.id,'INSERT','','id=' || NEW.id || ', name=' || NEW.name || ', position=' || NEW.position || ', salary=' || NEW.salary, current_timestamp );
	return new;
	end if;
	return null;
end;
$$ language plpgsql;

create trigger trigger_employee_log
after insert on employees 
for each row 
execute function f_employee_log();

