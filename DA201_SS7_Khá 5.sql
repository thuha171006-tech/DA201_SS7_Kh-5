CREATE TABLE don_hang( 
id_don_hang INT PRIMARY KEY,
id_khach_hang INT,
danh_muc VARCHAR(100),
tong_tien INT,
ngay_dat DATE,
trang_thai VARCHAR(50) -- 'Hoan thanh', 'Da huy'
);

INSERT INTO don_hang ( id_don_hang, id_khach_hang, danh_muc , tong_tien, ngay_dat, trang_thai)
VALUES 
(1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');
-- Thống kê tổng số tiền chi tiêu cho mỗi khách hàng--
SELECT a.id_khach_hang ,SUM(a.tong_tien) as tong_chi_tieu
from don_hang a
group by id_khach_hang
order by tong_chi_tieu desc;
-- Đếm số lượng đơn hàng theo từng danh mục sản phẩm--
SELECT danh_muc,COUNT(id_don_hang) AS so_luong_don
FROM don_hang
GROUP BY danh_muc;
-- Tìm khách hàng có số đơn lớn hơn 1--
SELECT id_khach_hang
FROM don_hang
GROUP BY id_khach_hang
HAVING COUNT(id_don_hang) > 1;
-- Liệt kê các danh mục có tổng doanh thu (chỉ tính các đơn 'Hoan thanh') lớn hơn 10,000,000--
SELECT danh_muc,SUM(tong_tien) AS tong_doanh_thu
FROM don_hang
WHERE trang_thai = 'Hoan thanh'  
GROUP BY danh_muc                   
HAVING SUM(tong_tien) > 10000000;


 
