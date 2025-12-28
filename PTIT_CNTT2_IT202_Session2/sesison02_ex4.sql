CREATE database session02_ex4;

use session02_ex4;

CREATE table Teacher(
	teacher_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null unique
);

CREATE table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(255) not null,
    credits int check(credits > 0),
    teacher_id int,
    foreign key(teacher_id) references Teacher(teacher_id)
);