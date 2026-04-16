create database shoping;
use shoping;
create table orders (
	orderid int primary key auto_increment,
    customername varchar(50),
    orderdate datetime,
    totalamount decimal(18,2),
    `status` varchar(20)
);
insert into orders (customer, orderdate, totalamount, `status`) values 
('nguyễn văn a', '2023-04-04', 5000000, completed),
('nguyễn văn a', '2023-04-14', 5000000, canceled),
('nguyễn văn a', '2023-04-24', 5000000, pending),
('nguyễn văn a', '2023-04-21', 5000000, canceled);

-- có 2 giải pháp là xóa mềm hoặc không xóa mà chỉ đánh dấu
-- ưu điểm xóa mềm là khi lưu những đơn hàng chết ra bảng mới và xóa đơn hàng chết ở bảng chĩnh thì khi load bảng chính sẽ nhanh hơn vì không cần phải load hết
-- đánh dấu giúp tuy tốn dung lượng nhưng vẫn giữ được dữ liệu để sử dụng sau này

create table canceled_items (
	orderid int primary key auto_increment,
    customername varchar(50),
    orderdate datetime,
    totalamount decimal(18,2),
    `status` varchar(20)
);
insert into cancel_items (orderid, customername, orderdate, totalamount, `status`) 
select orderid, customername, orderdate, totalamount, `status` from orders
where `status` = 'canceled' ;
delete from orders 
where `status` = 'canceled' ;
