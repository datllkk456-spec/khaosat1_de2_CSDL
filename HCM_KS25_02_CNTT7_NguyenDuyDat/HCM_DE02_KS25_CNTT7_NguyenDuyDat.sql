create database librarymanagement;
use librarymanagement;

create table book (
    book_id varchar(10) primary key,
    title varchar(255) not null,
    author varchar(100) not null,
    publishyear int,
    quantity int default 0 check (quantity >= 0)
);

create table reader (
    reader_id varchar(10) primary key,
    fullname varchar(100) not null,
    email varchar(100),
    phone varchar(15),
    birthdate date
);

create table borrow_card (
    card_id varchar(10) primary key,
    borrow_date date not null,
    return_date date,
    reader_id varchar(10) not null,
    foreign key (reader_id) references reader(reader_id)
);

create table borrow_detail (
    card_id varchar(10) not null,
    book_id varchar(10) not null,
    status varchar(10) check (status in ('mới','cũ')),
    fee decimal(10,2),
    primary key (card_id, book_id),
    foreign key (card_id) references borrow_card(card_id),
    foreign key (book_id) references book(book_id)
);

alter table reader
add address varchar(255);

alter table book
change publishyear nam_phat_hanh int;

drop table borrow_detail; 
drop table borrow_card;

select * from reader;
select * from book;

insert into book 
values
('b001','lập trình sql căn bản','nguyễn văn a',2018,10),
('b002','dế mèn phiêu lưu ký','tô hoài',2016,5),
('b003','tôi thấy hoa vàng trên cỏ xanh','nguyễn nhật ánh',2017,7),
('b004','mắt biếc','nguyễn nhật ánh',2015,4),
('b005','tuổi thơ dữ dội','phùng quán',2020,6);

insert into reader 
values
('r001','nguyễn văn b','b@gmail.com','0123456789','2000-01-01',null),
('r002','trần thị c',null,'0987654321','1999-02-02',null),
('r003','lê văn d','d@gmail.com','0111111111','2001-03-03',null),
('r004','phạm văn e','e@gmail.com','0222222222','1998-04-04',null),
('r005','hoàng văn f','f@gmail.com','0333333333','2002-05-05',null);

insert into borrow_card 
values
('bc001','2026-04-01','2026-04-10','r001'),
('bc002','2026-04-05','2026-04-15','r002'),
('bc003','2026-03-01','2026-03-10','r003'),
('bc004','2026-04-10','2026-04-20','r001'),
('bc005','2026-02-01','2026-02-10','r004');

insert into borrow_detail 
values
('bc001','b001','mới',10000),
('bc002','b002','cũ',5000),
('bc003','b003','mới',12000),
('bc004','b004','cũ',8000),
('bc004','b005','mới',15000);

select * from book;
select * from reader;
select * from borrow_card;
select * from borrow_detail;

update book
set quantity = quantity + 5
where author = 'nguyễn nhật ánh';

set sql_safe_updates = 0;
delete from reader
where email is null;
set sql_safe_updates = 1;

select * from book
where nam_phat_hanh between 2015 and 2023;

select fullname, card_id
from reader, borrow_card
where reader.reader_id = borrow_card.reader_id
  and month(borrow_date) = 4
  and year(borrow_date) = 2026;

select title from book
where book_id in (
    select book_id from borrow_detail
    where card_id = 'bc001'
);









