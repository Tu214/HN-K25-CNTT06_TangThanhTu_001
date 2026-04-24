create database hackathon_csdl;
use hackathon_csdl;

-- PHẦN 1: Tạo CSDL và các bảng:

-- 1.Tạo bảng (15 điểm) Tạo CSDL, 4 bảng với cấu trúc và kiểu dữ liệu hợp lý. Đảm bảo có các khóa chính (PK) và khóa ngoại (FK) để liên kết các bảng.
create table Creator(
	creator_id varchar(5) primary key not null,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null unique,
    creator_plaform varchar(50) not null
);

create table Studio(
	studio_id varchar(5) primary key not null,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null ,
    hourly_price decimal(10,2) not null,
    studio_plaform varchar(20) not null
);

create table LiveSession(
	session_id int primary key auto_increment,
    creator_id varchar(5) not null,
    studio_id varchar(5) not null,
    session_date date not null,
    duration_hours int,
    foreign key(creator_id) references Creator(creator_id),
    foreign key(studio_id) references Studio(studio_id)
);

create table Payment(
	payment_id int primary key auto_increment,
    session_id int not null,
    payment_method varchar(50) not null,
    payment_amount decimal(10,2) not null,
    payment_date date not null,
    foreign key(session_id) references LiveSession(session_id)
);

-- 2. Chèn dữ liệu (10 điểm) Thêm dữ liệu vào 4 bảng đã tạo:
insert into Creator(creator_id, creator_name, creator_email, creator_phone, creator_plaform)
value	('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
		('CR02','Tran Thi B','b@live.com','0902222222','Youtube'),
        ('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
        ('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
        ('CR05','Vu Hoang E','e@live.com','0905555555','Shopee live');
        
insert into Studio(studio_id, studio_name, studio_location, hourly_price, studio_plaform)
value	('ST01','Studio A','Ha Noi',20.00,'Available'),
		('ST02','Studio B','HCM',25.00,'Available'),
        ('ST03','Studio C','Danang',30.00,'Booked'),
        ('ST04','Studio D','Ha Noi',22.00,'Available'),
        ('ST05','Studio E','Can Tho',18.00,'Maintenance');
        
insert into LiveSession(creator_id, studio_id, session_date, duration_hours)
value	('CR01', 'ST01', '2025-05-01', 3),
		('CR02', 'ST02', '2025-05-02', 4),
		('CR03', 'ST03', '2025-05-03', 2),
		('CR01', 'ST04', '2025-05-04', 5),
		('CR05', 'ST02', '2025-05-05', 1);
        
insert into Payment(session_id, payment_method, payment_amount, payment_date)
value	(1, 'Cash', 60.00, '2025-05-01'),
		(2, 'Credit Card', 100.00, '2025-05-02'),
		(3, 'Bank Transfer', 60.00, '2025-05-03'),
		(4, 'Credit Card', 110.00, '2025-05-04'),
		(5, 'Cash', 25.00, '2025-05-05');

set sql_safe_updates = 0; 
-- 3.Cập nhật creator_platform của creator CR03 thành "YouTube".(5 điểm)
update creator 
set creator_platform  = 'YouTube'
where creator_id = 'CR03';

-- 4.Do studio ST05 hoạt động trở lại, cập nhật studio_status = 'Available' và giảm hourly_price 10%.(5 điểm)
update Studio 
set studio_plaform = 'Available'
where studio_id = 'ST05';

-- 5.Xóa các payment có payment_method = 'Cash' và payment_date trước ngày 2025-05-03. (5 điểm)
delete from Payment
where payment_method = 'Cash'
and payment_date < '2025-05-03';

-- PHẦN 2: Truy vấn dữ liệu cơ bản

-- 6.Liệt kê studio có studio_status = 'Available' và hourly_price > 20. (5 điểm)
select *
from Studio
where studio_plaform = 'Available'
and hourly_price > 20;

-- 7.Lấy thông tin creator (creator_name, creator_phone) có nền tảng là TikTok.(5 điểm)
select creator_name, creator_phone
from creator
where creator_plaform = 'Tiktok';

-- 8.Hiển thị danh sách studio gồm studio_id, studio_name, hourly_price sắp xếp theo giá thuê giảm dần.(5 điểm)
select studio_id, studio_name, hourly_price 
from studio
order by hourly_price desc;

-- 9.Lấy 3 payment đầu tiên có payment_method = 'Credit Card'. (5 điểm)
select *
from payment
where payment_method = 'Credit Card'
limit 3;

-- 10.Hiển thị danh sách creator gồm creator_id, creator_name bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo.(5 điểm
select creator_id, creator_name 
from creator
limit 2 offset 2;

-- PHẦN 3: Truy vấn dữ liệu nâng cao

-- 1.Hiển thị danh sách livestream gồm: session_id, creator_name, studio_name, duration_hours, payment_amount. (5 điểm
select ls.session_id, c.creator_name, s.studio_name, ls.duration_hours, p.payment_amount
from Creator c
join livesession ls on c.creator_id = ls.creator_id
join studio s on ls.studio_id = s.studio_id
join payment p on ls.session_id = p.session_id;

-- 2.Liệt kê tất cả studio và số lần được sử dụng (kể cả studio chưa từng được thuê). (5 điểm)
select s.studio_id, s.studio_name, s.studio_location, s.hourly_price, s.studio_plaform, ls.duration_hours 
from studio s
left join LiveSession ls on s.studio_id = ls.studio_id;

-- 3.Tính tổng doanh thu theo từng payment_method.
select payment_method, sum(payment_amount) as 'tổng doanh thu'
from payment
group by payment_method;

-- 4.Thống kê số session của mỗi creator chỉ hiển thị creator có từ 2 session trở lên. (5 điểm)
select creator_id, count(creator_id) as session
from livesession
group by creator_id
having count(creator_id) >= 2;

-- 5. Lấy studio có hourly_price cao hơn mức trung bình của tất cả studio. (5 điểm)
select *
from studio
where hourly_price > (select avg(hourly_price) from studio);

-- 6.Hiển thị creator_name, creator_email của những creator đã từng livestream tại Studio B. (5 điểm)
select c.creator_name, c.creator_email
from LiveSession ls
join creator c on c.creator_id = ls.creator_id
where ls.studio_id = 'ST02';

-- 7.Hiển thị báo cáo tổng hợp gồm: session_id, creator_name, studio_name, payment_method, payment_amount. (5 điểm)
select ls.session_id, c.creator_name, s.studio_name,p.payment_method ,p.payment_amount
from Creator c
join livesession ls on c.creator_id = ls.creator_id
join studio s on ls.studio_id = s.studio_id
join payment p on ls.session_id = p.session_id;
