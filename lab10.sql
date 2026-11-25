-- prelude
DROP TABLE IF EXISTS rentals;
DROP TABLE IF EXISTS films;
DROP TABLE IF EXISTS customers;



CREATE TABLE customers (
                           customer_id   SERIAL PRIMARY KEY,
                           first_name    TEXT NOT NULL,
                           last_name     TEXT NOT NULL,
                           email         TEXT,
                           active        BOOLEAN NOT NULL DEFAULT TRUE,
                           created_at    TIMESTAMP NOT NULL DEFAULT NOW()
);


CREATE TABLE films (
                       film_id       SERIAL PRIMARY KEY,
                       title         TEXT NOT NULL,
                       release_year  INT,
                       rental_rate   NUMERIC(5,2) NOT NULL,
                       length        INT,             
                       rating        TEXT            
);



CREATE TABLE rentals (
                         rental_id     SERIAL PRIMARY KEY,
                         customer_id   INT NOT NULL REFERENCES customers(customer_id),
                         film_id       INT NOT NULL REFERENCES films(film_id),
                         rental_date   DATE NOT NULL,
                         return_date   DATE            
);



INSERT INTO customers (first_name, last_name, email, active, created_at) VALUES
                                                                             ('John',     'Smith',    'john.smith@example.com',   TRUE,  '2023-01-10'),
                                                                             ('Emily',    'Johnson',  'emily.johnson@example.com',TRUE,  '2023-02-05'),
                                                                             ('Michael',  'Brown',    'michael.brown@example.com',TRUE,  '2023-03-12'),
                                                                             ('Sarah',    'Davis',    'sarah.davis@example.com',  TRUE,  '2023-04-01'),
                                                                             ('David',    'Wilson',   'david.wilson@example.com', FALSE, '2023-05-20'),
                                                                             ('Laura',    'Taylor',   'laura.taylor@example.com', TRUE,  '2023-06-15'),
                                                                             ('Robert',   'Anderson', 'robert.anderson@example.com',TRUE,'2023-07-03'),
                                                                             ('Anna',     'Thomas',   'anna.thomas@example.com',   TRUE, '2023-08-22'),
                                                                             ('James',    'Moore',    'james.moore@example.com',   TRUE, '2023-09-09'),
                                                                             ('Olivia',   'Martin',   'olivia.martin@example.com', TRUE, '2023-10-01');



INSERT INTO films (title, release_year, rental_rate, length, rating) VALUES
                                                                         ('Alien Adventure',              2001, 2.99, 120, 'PG-13'),
                                                                         ('Brave Hearts',                 2005, 3.99, 140, 'R'),
                                                                         ('City Lights',                  1999, 1.99, 95,  'PG'),
                                                                         ('Dark Horizon',                 2010, 2.49, 110, 'PG-13'),
                                                                         ('Eternal Summer',               2015, 3.49, 105, 'PG'),
                                                                         ('Furious Roads',                2011, 4.49, 130, 'PG-13'),
                                                                         ('Golden Age',                   2003, 2.99, 115, 'PG'),
                                                                         ('Haunted House',                2008, 2.49, 100, 'R'),
                                                                         ('Island of Dreams',             2019, 3.99, 125, 'PG-13'),
                                                                         ('Alpine Legend',                2004, 1.99, 90,  'PG');



INSERT INTO rentals (customer_id, film_id, rental_date, return_date) VALUES
(1, 1, '2023-07-01', '2023-07-03'),
(1, 2, '2023-07-05', '2023-07-10'),
(1, 9, '2023-08-01', '2023-08-05'),


(2, 3, '2023-07-02', '2023-07-04'),
(2, 4, '2023-07-15', '2023-07-18'),
(2, 9, '2023-08-10', '2023-08-15'),


(3, 5, '2023-07-03', '2023-07-07'),
(3, 6, '2023-07-20', '2023-07-28'),
(3, 1, '2023-08-12', '2023-08-20'),


(4, 7, '2023-07-04', '2023-07-05'),
(4, 8, '2023-07-08', '2023-07-09'),
(4, 2, '2023-08-03', '2023-08-10'),


(5, 1, '2023-07-10', '2023-07-13'),
(5, 3, '2023-07-18', '2023-07-22'),


(6, 9, '2023-07-11', '2023-07-15'),
(6, 10,'2023-07-25', '2023-07-26'),


(7, 4, '2023-07-12', '2023-07-17'),
(7, 6, '2023-08-01', '2023-08-08'),


(8, 2, '2023-07-13', '2023-07-16'),
(8, 5, '2023-08-05', '2023-08-12'),


(9, 8, '2023-07-14', '2023-07-19'),


(10,7, '2023-07-16', '2023-07-18'),
(10,1, '2023-08-07', NULL);   




-- task 1
create or replace function get_customer_full_name(p_customer_id integer)
returns text
as $$
declare
full_name text;
begin
	select (first_name || ' ' || last_name)
	into full_name
	from customers
	where customer_id = p_customer_id;
	return full_name;
end;
$$
language plpgsql;
select get_customer_full_name(1); -- Expected: John Smith, Got: John Smith. Status: 200 (ok)
select get_customer_full_name(999); -- Expected: null, Got: null, Status: 200 (ok)



-- task 2
create or replace function get_rental_duration (p_customer_id integer)
returns integer
as $$
declare
total_days integer := 0;
begin
	select coalesce(sum(return_date - rental_date), 0)
	into total_days
	from rentals
	where customer_id = p_customer_id and return_date is not null;
	return total_days;
end;
$$
language plpgsql;

select get_rental_duration(1); -- 11
select get_rental_duration(2); -- 10


-- task 3
-- assume that get_rental_duration exists
create or replace function get_rental_duration (p_customer_id integer, p_from_date date)
returns integer
as $$
declare
total_days integer := 0;
begin
	select coalesce(sum(return_date - rental_date), 0)
	into total_days
	from rentals
	where p_customer_id = customer_id and rental_date >= p_from_date and return_date is not null;

	return total_days;
end;
$$
language plpgsql;

select get_rental_duration(1); -- 11, works well (status: 200 (ok))
select get_rental_duration(1, '2023-08-01'); -- 4, also works well via overloading (status: 200 (ok))



-- task 4
create or replace function get_rental_hi_lo (in p_customer_id integer, out max_days integer, out min_days integer)
as $$
begin
	select max(return_date - rental_date), min(return_date - rental_date)
	into max_days, min_days
	from rentals
	where customer_id = p_customer_id and return_date is not null;
end;
$$
language plpgsql;
select * from get_rental_hi_lo(1); -- max_days: 5 || min_days: 2 (status: 200 (ok))


-- task 5
create or replace function apply_discount (inout p_rate numeric, in p_discount_percent numeric)
as $$
begin
	p_rate := p_rate * (1 - p_discount_percent/100);
end;
$$
language plpgsql;
select apply_discount(30, 10); -- expected: 27, got: 27.0x20 (status: 201 (ok, got 0s))
select apply_discount(10, 25); -- expected: 7.5, got: 7,5_0x19 (status: 201 (ok, got 0s))



-- task 6
create or replace function sum_and_avg (variadic p_values numeric[], out total numeric, out avg_value numeric)
as $$
begin
	select sum(row_values), avg(row_values)
	into total, avg_value
	from unnest(p_values) as row_values;
	return;
end;
$$
language plpgsql;
select * from sum_and_avg(1, 2, 3); -- expected: total: 6 || avg_value: 2, got: total: 6 || avg_value: 2.0x20 (status: 201 (ok, trailing 0s))
select * from sum_and_avg(10.5, 20.5, 30.0, 40.0); -- expected: total: 101 || avg_value: 25.25, got: total: 101 || avg_value: 25.250x18 (status: 201 (ok, trailing 0s))


-- task 7
create or replace function get_films_by_pattern (p_pattern varchar)
returns table (
film_id int,
film_title varchar,
film_year int,
film_rating text
)
as $$
begin
	return query
		select f.film_id, cast(f.title as varchar) as film_title, f.release_year as film_year, f.rating as film_rating
		from films f
		where f.title like p_pattern;
end;
$$
language plpgsql;
select * from get_films_by_pattern('A%'); -- got: Allen Adventure (f.id - 1), Alpine Legend (f.id - 10)
select * from get_films_by_pattern('%land%'); -- got: Island of Dreams (f.id - 9)


-- task 8
create or replace function get_customer_rentals (p_customer_id integer)
returns table (
rental_id int,
film_title text,
rental_date date,
return_date date,
rental_days int
)
as $$
begin
	return query
		select r.rental_id, f.title, r.rental_date as r_rental_date, r.return_date as r_return_date, coalesce(r.return_date - r.rental_date, 0) as r_days
		from rentals r
		join films f on r.film_id = f.film_id
		where r.customer_id = p_customer_id;
end;
$$
language plpgsql;

SELECT * FROM get_customer_rentals(1); -- Here used 0 in null-checking.



-- task 9
create or replace function get_rental_stats (p_customer_id integer)
returns text
as $$
-- main block
declare
	num_of_rentals integer := 0;
	total_days integer := 0;
	result_text text;
begin
	-- subblock, querying and populating MAIN block, hence, nested block
	declare
		v_customer_id integer := p_customer_id;
	begin
		select count(customer_id), sum(coalesce(return_date - rental_date, 0))
		into num_of_rentals, total_days
		from rentals
		where customer_id = v_customer_id;
	end;
	result_text := format('Customer %s: rentals = %s, total days = %s', p_customer_id, num_of_rentals, total_days);
	return result_text;
end;
$$
language plpgsql;

select * from get_rental_stats(2);


-- task 10
create or replace function get_customer_rentals_count (p_customer_id integer, p_only_returned boolean default true)
returns integer
as $$
declare
	cnt integer := 0;
begin
	select count(customer_id)
	into cnt
	from rentals
	where customer_id = p_customer_id and (not p_only_returned or return_date is not null); -- logical expression in brackets is r -> return_date nullity implication
	return cnt;
end;
$$
language plpgsql;
SELECT get_customer_rentals_count(1);  -- 3
SELECT get_customer_rentals_count(1, false);  -- 3
select get_customer_rentals_count(10); -- 1, because there is nonreturned rental for customer_id 10
select get_customer_rentals_count(10, false); -- 2, because nonreturned rental counts