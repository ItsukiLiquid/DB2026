-- prelude
DROP TABLE IF EXISTS payments        CASCADE;
DROP TABLE IF EXISTS enrollments     CASCADE;
DROP TABLE IF EXISTS courses         CASCADE;
DROP TABLE IF EXISTS instructors     CASCADE;
DROP TABLE IF EXISTS students        CASCADE;


CREATE TABLE students (
                          student_id     SERIAL PRIMARY KEY,
                          full_name      TEXT        NOT NULL,
                          email          TEXT        NOT NULL UNIQUE,
                          enrollment_year INT        NOT NULL,
                          status         TEXT        NOT NULL DEFAULT 'active'
);


CREATE TABLE instructors (
                             instructor_id  SERIAL PRIMARY KEY,
                             full_name      TEXT        NOT NULL,
                             email          TEXT        NOT NULL UNIQUE,
                             hire_date      DATE        NOT NULL,
                             base_salary    NUMERIC(10,2) NOT NULL
);


CREATE TABLE courses (
                         course_id      SERIAL PRIMARY KEY,
                         title          TEXT        NOT NULL,
                         category       TEXT        NOT NULL,
                         difficulty     TEXT        NOT NULL,
                         instructor_id  INT         NOT NULL REFERENCES instructors(instructor_id),
                         price          NUMERIC(10,2) NOT NULL,
                         is_active      BOOLEAN     NOT NULL DEFAULT TRUE
);


CREATE TABLE enrollments (
                             enrollment_id  SERIAL PRIMARY KEY,
                             student_id     INT     NOT NULL REFERENCES students(student_id),
                             course_id      INT     NOT NULL REFERENCES courses(course_id),
                             enrolled_at    DATE    NOT NULL,
                             final_grade    NUMERIC(3,1),
                             status         TEXT    NOT NULL
);


CREATE TABLE payments (
                          payment_id     SERIAL PRIMARY KEY,
                          student_id     INT     NOT NULL REFERENCES students(student_id),
                          course_id      INT     NOT NULL REFERENCES courses(course_id),
                          amount         NUMERIC(10,2) NOT NULL,
                          paid_at        DATE    NOT NULL,
                          method         TEXT    NOT NULL
);



INSERT INTO students (full_name, email, enrollment_year, status) VALUES
                                                                     ('Amy Dunn',      'amy@example.com',      2022, 'active'),
                                                                     ('Bruce Wayne',          'batman@example.com',  2021, 'active'),
                                                                     ('Gustavo Fring',      'just_call_me_gus@example.com',    2023, 'active'),
                                                                     ('Bellatrix Lestrange',       'bella@example.com',      2020, 'graduated'),
                                                                     ('John Wick',        'keanu@example.com',      2021, 'suspended'),
                                                                     ('Sarah Connor',        'terminator@example.com',      2022, 'active'),
                                                                     ('Nolan Grayson',      'omniman@example.com',     2020, 'graduated'),
                                                                     ('Elliot Alderson',         'mr.robot@example.com',     2023, 'active'),
                                                                     ('Tyler Durden',       'i_m_not_real@example.com',        2022, 'active'),
                                                                     ('Ellen Ripley',      'alien_hunter@example.com',      2021, 'active');


INSERT INTO instructors (full_name, email, hire_date, base_salary) VALUES
                                                                       ('Hannibal Lecter',  'chesapeake@example.com',   '2018-03-10', 3500.00),
                                                                       ('Dolores Umbridge',    'dolores@example.com',   '2019-07-01', 2700.00),
                                                                       ('Tony Soprano', 'soprano@example.com', '2020-01-15', 3000.00),
                                                                       ('Lisbeth Salander',      'lisbeth@example.com', '2017-11-20', 2600.00),
                                                                       ('Dexter Morgan',       'bayharborbutcher@example.com',  '2021-05-05', 3200.00),
                                                                       ('Ilsa Faust',     'missionimpossible@example.com','2016-09-30', 2800.00);


INSERT INTO courses (title, category, difficulty, instructor_id, price, is_active) VALUES
                                                                                       ('Intro to Databases',       'Databases', 'beginner',    1, 150.00, TRUE),
                                                                                       ('SQL for Developers',       'Databases', 'intermediate',1, 200.00, TRUE),
                                                                                       ('Advanced PostgreSQL',      'Databases', 'advanced',    1, 250.00, TRUE),
                                                                                       ('Python Basics',            'Programming','beginner',   2, 120.00, TRUE),
                                                                                       ('Python for Data Analysis', 'Programming','intermediate',2,180.00, TRUE),
                                                                                       ('Web Development with JS',  'Web',        'intermediate',4,190.00, TRUE),
                                                                                       ('Intro to Cybersecurity',   'Security',   'beginner',   3, 160.00, TRUE),
                                                                                       ('Machine Learning 101',     'AI',         'intermediate',5,220.00, TRUE);


INSERT INTO enrollments (student_id, course_id, enrolled_at, final_grade, status) VALUES
                                                                                      (1, 1, '2022-09-01',  9.0, 'completed'),
                                                                                      (1, 2, '2023-02-10',  8.5, 'completed'),
                                                                                      (1, 5, '2023-10-05', NULL, 'enrolled'),

                                                                                      (2, 1, '2021-09-10',  7.5, 'completed'),
                                                                                      (2, 4, '2022-01-15',  8.0, 'completed'),
                                                                                      (2, 7, '2023-03-20', NULL, 'enrolled'),

                                                                                      (3, 4, '2023-02-01',  9.5, 'completed'),
                                                                                      (3, 5, '2023-09-01', NULL, 'enrolled'),

                                                                                      (4, 1, '2020-02-01',  8.0, 'completed'),
                                                                                      (4, 2, '2020-09-01',  8.5, 'completed'),
                                                                                      (4, 3, '2021-03-01',  7.0, 'completed'),

                                                                                      (5, 7, '2021-04-10',  6.5, 'completed'),

                                                                                      (6, 1, '2022-09-15',  9.0, 'completed'),
                                                                                      (6, 6, '2023-01-20',  8.0, 'completed'),

                                                                                      (7, 3, '2020-10-01',  7.5, 'completed'),
                                                                                      (7, 8, '2021-04-01',  8.5, 'completed'),

                                                                                      (8, 4, '2023-03-01', NULL, 'enrolled'),
                                                                                      (8, 6, '2023-05-01', NULL, 'enrolled'),

                                                                                      (9, 2, '2022-11-01',  7.0, 'completed'),
                                                                                      (9, 5, '2023-02-01',  8.0, 'completed'),

                                                                                      (10, 7, '2021-09-01', 9.0, 'completed'),
                                                                                      (10, 8, '2022-02-01', 8.5, 'completed');


INSERT INTO payments (student_id, course_id, amount, paid_at, method) VALUES
                                                                          (1, 1, 150.00, '2022-08-25', 'card'),
                                                                          (1, 2, 200.00, '2023-02-05', 'card'),
                                                                          (1, 5, 180.00, '2023-10-01', 'card'),

                                                                          (2, 1, 150.00, '2021-09-05', 'cash'),
                                                                          (2, 4, 120.00, '2022-01-10', 'card'),
                                                                          (2, 7, 160.00, '2023-03-15', 'transfer'),

                                                                          (3, 4, 120.00, '2023-01-25', 'card'),
                                                                          (3, 5, 180.00, '2023-08-25', 'card'),

                                                                          (4, 1, 150.00, '2020-01-25', 'card'),
                                                                          (4, 2, 200.00, '2020-08-25', 'card'),
                                                                          (4, 3, 250.00, '2021-02-20', 'transfer'),

                                                                          (5, 7, 160.00, '2021-04-05', 'cash'),

                                                                          (6, 1, 150.00, '2022-09-10', 'card'),
                                                                          (6, 6, 190.00, '2023-01-15', 'card'),

                                                                          (7, 3, 250.00, '2020-09-25', 'transfer'),
                                                                          (7, 8, 220.00, '2021-03-25', 'card'),

                                                                          (9, 2, 200.00, '2022-10-25', 'card'),
                                                                          (9, 5, 180.00, '2023-01-25', 'card'),

                                                                          (10,7, 160.00, '2021-08-25', 'transfer'),
                                                                          (10,8, 220.00, '2022-01-25', 'card')



-- task 1
select s.full_name, s.email, c.title, c.category, e.enrolled_at
from students s
join enrollments e on e.student_id = s.student_id
join courses c on c.course_id = e.course_id
where s.status = 'active' and c.is_active = true;



-- task 2
select c.course_id, c.title, count(e.student_id), cast (avg(e.final_grade) as numeric(4, 3))
from courses c
join enrollments e on e.course_id = c.course_id
where e.status = 'completed'
group by c.course_id;

-- task 3
select s.full_name as student_name, c.title, p.amount, p.paid_at, i.full_name as instructor_name
from payments p
join students s on p.student_id = s.student_id
join courses c on p.course_id = c.course_id
join instructors i on c.instructor_id = i.instructor_id;

-- task 4
create or replace view active_course_enrollments as
	select s.student_id, s.full_name, c.course_id, c.title, e.enrolled_at, e.status
	from enrollments e
	join students s on s.student_id = e.student_id
	join courses c on c.course_id = e.course_id
	where s.status <> 'active' and c.is_active = true;

select * from active_course_enrollments;

-- task 5
create or replace view only_active_students as
	select * from students
	where status = 'active'
	with local check option;

select * from only_active_students;
-- passes
insert into only_active_students (full_name, email, enrollment_year, status) values ('Nurdaulet Malik', 'n_malik@kbtu.kz', 2025, 'active');
-- fails
insert into only_active_students (full_name, email, enrollment_year, status) values ('Nurdaulet Malik2', 'minafeed645@gmail.com', 2021, 'graduated');
-- passes
update only_active_students set email = 'minafeed645@gmail.com' where student_id = 11;
-- fails
update only_active_students set status = 'graduated' where student_id = 11;


-- task 6
-- before index, planning_time: 3,958 ms, exec_time: 0,241 ms
explain analyze
select * from students where email = 'n_malik@kbtu.kz';

create unique index index_email_query
on students
using btree (email);

-- with index, planning time: 0,44 ms, exec_time: 0,086 ms
explain analyze
select * from students where email = 'n_malik@kbtu.kz';

-- diff between btree and hash
-- btree can work with range of data as well as equality, meanwhile hash works only for equality check values
-- however, hash is generally faster then btree when checking for equality


-- task 7
create or replace function get_student_total_paid (p_student_id int)
returns numeric
as $$
declare
total_sum numeric := 0;
begin
	select sum(amount)
	into total_sum
	from payments
	where student_id = p_student_id;

	return total_sum;
end;
$$
language plpgsql;

select get_student_total_paid (1); -- expected 530, got: 530.00. Status: 200 (ok)
select get_student_total_paid (999); -- null



-- task 8
create or replace function get_student_stats (p_student_id int, out total_paid numeric, out course_count int)
as $$
begin
	select sum(amount), count(distinct course_id)
	into total_paid, course_count
	from payments
	where student_id = p_student_id;
end;
$$
language plpgsql;

select * from get_student_stats(1); -- expected: total_paid: 530 || course_count: 3, got: total_paid: 530.00 || course_count: 3, status: 201 (ok, trailing 0s)
select * from get_student_stats (999); -- expected: total_paid: null || course_count: null, got: total_paid: null || course_count: 0, status: 300 (incorrect presentation: null instead of 0)




-- task 9
create or replace function apply_discount (inout price numeric)
as $$
begin
	price := price * 0.9;
end;
$$
language plpgsql;

select apply_discount(100); -- 90

update courses
set price = apply_discount(price)
where category = 'Databases'
returning course_id, title, category, price;



-- task 10
create role los_pollos_hermanos;
grant select on courses, instructors, payments to los_pollos_hermanos;
create user hacker1 password 'hacker1'; -- <-> create role hacker1 login;
create user hacker2 password 'hacker2'; -- <-> create role hacker2 login;

grant los_pollos_hermanos to hacker1, hacker2;


-- for hacker1 and hacker2 (from their connection)
select i.full_name, sum(p.amount)
from payments p
join courses c on c.course_id = p.course_id
join instructors i on i.instructor_id = c.instructor_id
group by i.full_name;

create role abc login password '1'; -- for showing permmission denied