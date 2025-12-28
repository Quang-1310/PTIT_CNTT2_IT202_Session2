CREATE database session02_ex2;

use session02_ex2;

CREATE table Student(
	student_id int primary key auto_increment,
    full_name varchar(255) not null
);

CREATE table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(255) not null,
    credits int check(credits > 0)
);