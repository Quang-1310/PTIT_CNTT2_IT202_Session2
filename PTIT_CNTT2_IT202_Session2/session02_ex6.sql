CREATE database session02_ex6;

use session02_ex6;

CREATE table Class(
	class_id int primary key auto_increment,
    class_name varchar(255) not null,
    year date
);

CREATE table Teacher(
	teacher_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null unique
);

CREATE table Student(
	student_id int primary key auto_increment,
    full_name varchar(255) not null,
    date_of_birth date,
    class_id int,
    foreign key(class_id) references Class(class_id)
);

CREATE table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(255) not null,
    credits int check(credits > 0),
    teacher_id int,
    foreign key(teacher_id) references Teacher(teacher_id)
);

CREATE table enrollment(
    enrollment_date date,
    student_id int,
    subject_id int,
    primary key(student_id, subject_id),
    foreign key(student_id) references Student(student_id),
    foreign key(subject_id) references Subject(subject_id)
);

CREATE table Score(
	student_id int,
    subject_id int, 
    process_score decimal(4,2) check(process_score >= 0 and process_score <=10),
    final_score decimal(4,2) check(final_score >= 0 and final_score <=10),
    primary key(student_id, subject_id),
    foreign key(student_id) references Student(student_id),
    foreign key(subject_id) references Subject(subject_id)
);