CREATE database session02_ex1;

use session02_ex1;

CREATE table Class(
	class_id int primary key auto_increment,
    class_name varchar(255) not null,
    year date
);

CREATE table Student(
	student_id int primary key auto_increment,
    full_name varchar(255) not null,
    date_of_birth date,
    class_id int,
    foreign key(class_id) references Class(class_id)
);