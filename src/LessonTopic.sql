
create table courses (
                         id serial primary key,
                         course_name varchar
);

create table mentors(
                        id serial primary key,
                        first_name varchar,
                        last_name varchar,
                        email varchar unique ,
                        phone_number varchar ,
                        course_id int references courses(id)
);

insert into courses (course_name)
values ('java'),
       ('js'),
       ('english');

insert into courses (course_name)
values ('softskill');


insert into mentors (first_name, last_name, email, phone_number, course_id)
VALUES ('Aizat','Duisheeva','aizat@gmail.com','0555121212','1'),
       ('Rabiya','Rabiya','rabiya@gmail.com','0777989898','2'),
       ('Aijamal','Asangazieva','aijamal@gmail.com','0999123456','3');


insert into mentors (first_name, last_name, email, phone_number, course_id)
VALUES ('Ainazik','Ainazik','ainazik@gmail.com','0777777777',null);

select * from mentors;
select * from courses;
-- cross join
select * from mentors,courses;
--inner join
select * from  mentors inner join courses as c on mentors.course_id=c.id;

--left outer join
select * from mentors left join courses as c on mentors.course_id=c.id;

--right outer join
select * from mentors right join courses as c on mentors.course_id=c.id;

-- full join
select * from mentors full join courses as c on mentors.course_id=c.id;


