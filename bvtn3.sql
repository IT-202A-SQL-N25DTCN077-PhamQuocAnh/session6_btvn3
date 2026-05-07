create database hotels_managementdb;
-- drop database hotels_managementdb;
use hotels_managementdb;

create table orders(
	id int primary key auto_increment,
	user_id int not null,
    status enum ('COMPLETE', 'CANCELLED') not null
);

-- User 1: 15 tổng, 7 hủy → ✅ ĐẠT
INSERT INTO orders (user_id, status) VALUES
(1, 'COMPLETE'), (1, 'CANCELLED'), (1, 'COMPLETE'), (1, 'CANCELLED'), (1, 'COMPLETE'),
(1, 'COMPLETE'), (1, 'CANCELLED'), (1, 'CANCELLED'), (1, 'COMPLETE'), (1, 'COMPLETE'),
(1, 'CANCELLED'), (1, 'COMPLETE'), (1, 'CANCELLED'), (1, 'CANCELLED'), (1, 'COMPLETE');
-- User 2: 12 tổng, 5 hủy → ❌ LOẠI (hủy = 5, không > 5)
INSERT INTO orders (user_id, status) VALUES
(2, 'COMPLETE'), (2, 'CANCELLED'), (2, 'COMPLETE'), (2, 'COMPLETE'), (2, 'CANCELLED'),
(2, 'COMPLETE'), (2, 'COMPLETE'), (2, 'CANCELLED'), (2, 'COMPLETE'), (2, 'CANCELLED'),
(2, 'COMPLETE'), (2, 'CANCELLED');
-- User 3: 9 tổng, 6 hủy → ❌ LOẠI (tổng = 9, không >= 10)
INSERT INTO orders (user_id, status) VALUES
(3, 'CANCELLED'), (3, 'COMPLETE'), (3, 'CANCELLED'), (3, 'COMPLETE'), (3, 'CANCELLED'),
(3, 'CANCELLED'), (3, 'CANCELLED'), (3, 'COMPLETE'), (3, 'CANCELLED');
-- User 4: 20 tổng, 8 hủy → ✅ ĐẠT
INSERT INTO orders (user_id, status) VALUES
(4, 'COMPLETE'), (4, 'CANCELLED'), (4, 'COMPLETE'), (4, 'COMPLETE'), (4, 'CANCELLED'),
(4, 'COMPLETE'), (4, 'CANCELLED'), (4, 'COMPLETE'), (4, 'COMPLETE'), (4, 'CANCELLED'),
(4, 'COMPLETE'), (4, 'COMPLETE'), (4, 'CANCELLED'), (4, 'COMPLETE'), (4, 'CANCELLED'),
(4, 'COMPLETE'), (4, 'COMPLETE'), (4, 'CANCELLED'), (4, 'COMPLETE'), (4, 'CANCELLED');

select 
user_id, 
count(*) as 'tong don',
sum(
case
	when status = 'CANCELLED' then 1
    else 0
end
 ) as 'total_cancelled'
 from orders
 group by user_id
 having count(*) >= 10
 and
 sum(case
	when status = 'CANCELLED' then 1
    else 0
end) > 5;


