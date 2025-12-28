CREATE database session02_ex5;

use session02_ex5;

CREATE table Student(
	student_id int primary key auto_increment,
    full_name varchar(255) not null
);

CREATE table Subject(
	subject_id int primary key auto_increment,
    subject_name varchar(255) not null,
    credits int check(credits > 0)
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