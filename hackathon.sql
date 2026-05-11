-- Phan 1
create database Hackathon;
use Hackathon;

-- 1 Tao bang
-- Bang Creator
create table Creators (
	creator_id varchar(5) primary key not null,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null unique,
    creator_platform varchar(50) not null
);

-- Bang Studio
create table Studios (
	studio_id varchar(5) primary key not null,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null,
    hourly_price decimal(10, 2) not null,
    studio_status varchar(20) not null
);

-- Bang LiveSession 
create table LiveSessions (
	session_id int primary key auto_increment,
    session_date date not null,
    duration_hours int not null,
    creator_id varchar(5) not null,
    studio_id varchar(5)  not null,
	foreign key (creator_id) references Creators(creator_id),
    foreign key (studio_id) references Studios(studio_id)
);

-- Bang Payment
create table Payments (
	payment_id int primary key auto_increment,
    payment_method varchar(50) not null,
    payment_amount decimal(10, 2) not null,
    payment_date date not null,
    session_id int not null,
    foreign key (session_id) references LiveSessions(session_id)
);

-- 2. Them du lieu
insert into Creators (creator_id, creator_name, creator_email, creator_phone, creator_platform)
values
	('CR01', 'Nguyen Van A', 'a@live.com', 0901111111, 'Tiktok'),
    ('CR02', 'Tran Thi B', 'b@live.com', 0902222222, 'Youtube'),
    ('CR03', 'Le Minh C', 'c@live.com', 0903333333, 'Facebook'),
    ('CR04', 'Pham Thi D', 'd@live.com', 0904444444, 'Tiktok'),
    ('CR05', 'Vu Hoang E', 'e@live.com', 0905555555, 'Shopee live');
    
insert into Studios (studio_id, studio_name, studio_location, hourly_price, studio_status)
values
	('ST01', 'Studio A', 'Ha Noi', 20.00, 'Available'),
    ('ST02', 'Studio B', 'HCM', 25.00, 'Available'),
    ('ST03', 'Studio C', 'Da Nang', 30.00, 'Booked'),
    ('ST04', 'Studio D', 'Ha Noi', 22.00, 'Available'),
    ('ST05', 'Studio E', 'Can Tho', 18.00, 'Maintenance');

insert into LiveSessions (creator_id, studio_id, session_date, duration_hours)
values
	('CR01', 'ST01', '2025-05-01', 3),
    ('CR02', 'ST02', '2025-05-02', 4),
    ('CR03', 'ST03', '2025-05-03', 2),
    ('CR04', 'ST04', '2025-05-04', 5),
    ('CR05', 'ST05', '2025-05-05', 1);
    
insert into Payments (session_id, payment_method, payment_amount, payment_date)
values
	(1, 'Cash', 60.00, '2025-05-01'),
    (2, 'Credit Card', 100.00, '2025-05-02'),
    (3, 'Bank Transfer', 60.00, '2025-05-03'),
    (4, 'Credit Card', 110.00, '2025-05-04'),
    (5, 'Cash', 25.00, '2025-05-05');
    
-- Chinh sua du lieu
-- 3
update Creators
set creator_platform = 'Youtube'
where creator_id = 'CR03';

-- 4
update Studios
set studio_status = 'Available', hourly_price = hourly_price * 0.9
where studio_id = 'ST05';

-- 5
set SQL_SAFE_UPDATES = 0;
delete from Payments
where payment_method = 'Cash';
set SQL_SAFE_UPDATES = 1;


set SQL_SAFE_UPDATES = 0;
delete from Payments
where payment_date < '2025-05-03';
set SQL_SAFE_UPDATES = 1;

-- em tách thành 2 điều kiện, 
-- em dùng and chạy chung thì có mỗi 1 điều kiện chạy ạ
set SQL_SAFE_UPDATES = 0;
delete from Payments
where payment_method = 'Cash' and payment_date < '2025-05-03';
set SQL_SAFE_UPDATES = 1;

-- Phan 2
-- 6
select * from Studios
where studio_status = 'Available' and hourly_price > 20;

-- 7
select creator_name, creator_phone from Creators
where creator_platform = 'Tiktok';

-- 8
select studio_id, studio_name, hourly_price from Studios
order by hourly_price desc;

-- 9
select * from Payments
where payment_method = 'Credit Card'
limit 3;

-- 10
select creator_id, creator_name from Creators
limit 2 offset 2;


-- Phan 3
-- 1
select 
	ls.session_id, c.creator_name, s.studio_name, 
	ls.duration_hours, p.payment_amount
from Creators c
inner join LiveSessions ls on ls.creator_id = c.creator_id
inner join Studios s on s.studio_id = ls.studio_id
inner join Payments p on p.session_id = ls.session_id;

-- 2
select 
	s.studio_id, s.studio_name, s.studio_location, 
	s.hourly_price, s.studio_status, 
	count(*) as used_value from Payments p
inner join LiveSessions ls on ls.session_id = p.session_id
inner join Studios s on s.studio_id = ls.studio_id
group by 
	s.studio_id, s.studio_name, s.studio_location, 
	s.hourly_price, s.studio_status;
-- Du lieu mau cho thay tat ca studio da dc thue qua 
    
-- 3
select payment_method, sum(payment_amount) as revenue from Payments
group by payment_method;

-- 4
select 
	c.creator_id, c.creator_name, c.creator_email, 
	c.creator_phone, c.creator_platform,
	count(session_id) as total_session
from Creators c
inner join LiveSessions ls on ls.creator_id = c.creator_id
group by 
	c.creator_id, c.creator_name, c.creator_email, 
	c.creator_phone, c.creator_platform
having count(session_id) >= 2;
-- Đề bài cho dữ liệu mỗi ng mỗi 1 session
-- nên điều kiện có từ 2 sesion trở lên sẽ ra bảng rỗng ạ
-- thầy thay điều kiện từ 2 thành 1 sẽ ra hoặc thêm 
-- dữ liệu bên dưới thì câu 4 sẽ có dữ liệu nha ạ
insert into LiveSessions (creator_id, studio_id, session_date, duration_hours)
values
	('CR04', 'ST01', '2025-05-06', 6);

-- 5
select avg(hourly_price) from Studios;

select studio_name, hourly_price from Studios
where hourly_price > (select avg(hourly_price) from Studios);

-- 6
select c.creator_name, c.creator_email from Creators c
inner join LiveSessions ls on ls.creator_id = c.creator_id
inner join Studios s on s.studio_id = ls.studio_id
where studio_name = 'Studio B';

-- 7
select 
	ls.session_id, c.creator_name, s.studio_name, 
	p.payment_method, p.payment_amount
from Creators c
inner join LiveSessions ls on ls.creator_id = c.creator_id
inner join Studios s on s.studio_id = ls.studio_id
inner join Payments p on p.session_id = ls.session_id;