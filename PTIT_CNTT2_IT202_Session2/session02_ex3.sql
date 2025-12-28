CREATE database session02_ex3;

use session02_ex3;

CREATE table Student(
	student_id int primary key auto_increment,
    full_name varchar(255) not null
);

CREATE table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(255) not null,
    credits int check(credits > 0)
);

CREATE table enrollment(
    enrollment_date date,
    student_id int,
    subject_id int,
    primary key(student_id, subject_id),
    foreign key(student_id) references Student(student_id),
    foreign key(subject_id) references Subject(subject_id)
);