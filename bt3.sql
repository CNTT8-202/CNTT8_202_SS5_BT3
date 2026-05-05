use ss05_03;	

-- nhập min_trust_score

-- nếu min_trust_score < 0: gán = 0

-- nếu min_trust_score > 100: gán = 100

-- tạo bảng drivers
create table drivers (
    id int primary key,
    name varchar(100),
    status varchar(20),
    trust_score int,
    distance_km float
);

-- thêm dữ liệu mẫu
insert into drivers (id, name, status, trust_score, distance_km) values
(1, 'an', 'available', 85, 1.5),
(2, 'binh', 'available', 90, 1.5),
(3, 'cuong', 'busy', 95, 0.8),
(4, 'dung', 'available', 70, 1.0),
(5, 'huy', 'available', 88, 0.5);

-- query lọc tài xế
select *
from drivers
where status = 'available'
  and trust_score >= 80
order by distance_km asc, trust_score desc;