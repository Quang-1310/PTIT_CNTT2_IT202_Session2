CREATE database session02_ex7;

use session02_ex7;

CREATE table Customer(
	customer_id int primary key auto_increment,
    full_name VARCHAR(255) not null,
    card_id VARCHAR(20) not null unique, 
    phone VARCHAR(15) not null unique
);

CREATE table Account(
	account_number varchar(20)	primary key,
    customer_id int,
    balance decimal(15, 2) default 0 check (balance >= 0), 
	foreign key(customer_id) references Customer(customer_id)
);

CREATE table Partner(
	partner_id int primary key auto_increment,
    partner_name varchar(255) not null,
    address varchar(255),
    email varchar(255) not null unique
);

CREATE table TuitionBill(
	bill_id int primary key auto_increment,
    bill_code varchar(50) unique not null,
    partner_id int,
    amount decimal(15, 2) not null check (amount > 0), 
    status varchar(20) default 'Pending',            
    foreign key (partner_id) references Partner(partner_id)
);

CREATE table Transaction(
	transaction_id int primary key auto_increment,
    account_number varchar(20),
    bill_id int unique,
    transaction_amount decimal(15, 2) CHECK (transaction_amount > 0),
    transaction_date datetime default current_timestamp, 
    foreign key (account_number) references Account(account_number),
    foreign key (bill_id) references TuitionBill(bill_id)
);