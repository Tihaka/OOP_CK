-- Tao CSDL QuanLyCuaHangGaRanKFC
CREATE DATABASE FastFoodKFC
GO

USE FastFoodKFC
GO

-- Tao bang khach hang
CREATE TABLE dbo.Customer(
	MaKH int PRIMARY KEY,
	HoTen varchar(30) NULL,
	SDT varchar(15) NULL,
	DiemTichLuy int NULL
);
GO

-- Tao bang nhan vien
CREATE TABLE dbo.Employee(
	MaNV int PRIMARY KEY,
	TenNV varchar(30) NULL,
	ChucVu varchar(30) NOT NULL CHECK (ChucVu IN('Nhan vien ban hang', 'Quan ly')),
	SDT varchar(15) NULL,
	NgayBatDau Date NULL
);
GO


-- Tao bang san pham
CREATE TABLE dbo.Product(
	MaSP int PRIMARY KEY,
	TenSP varchar(50) NULL,
	DonGia DECIMAL(10,2) NULL,
	TinhTrang varchar(30) NOT NULL CHECK (TinhTrang IN('Co san', 'Het hang')),
	HinhAnh varchar(255) NULL
);
GO

-- Tao bang hoa don
CREATE TABLE dbo.Invoice(
	MaHD int PRIMARY KEY,
	Makhachhang int references Customer(MaKH),
	Manhanvien int references Employee(MaNV),
	ThoiGianTT DATETIME,
    TongTien DECIMAL(10,2) NULL,
    HinhThucTT varchar(30) NOT NULL CHECK (HinhThucTT IN('Tien mat', 'The', 'Chuyen khoan')),
    SoTienNhan DECIMAL(10,2) NULL
);
GO

-- Tao bang chi tiet hoa don
CREATE TABLE dbo.Invoice_detail(
	MaHoaDon int references Invoice(MaHD),
	MaSanPham int references Product(MaSP),
	SoLuong int NULL,
	ThanhTien DECIMAL(10,2) NULL
	PRIMARY KEY (MaHoaDon, MaSanPham)
);
GO


-- Tao bang khuyen mai
CREATE TABLE Promotion(
	MaKM int PRIMARY KEY,
	ThoiGianHL DATETIME,
	DieuKien Text,
	MucGiamGia DECIMAL(10,2)
);
GO

-- Tao bang khach hang nhan khuyen mai
CREATE TABLE Customer_Promotion(
	Ma_KH int references Customer(MaKH),
	Ma_KM int references Promotion(MaKM),
	PRIMARY KEY (Ma_KH, Ma_KM)
)

Insert into Customer (MaKH, Hoten, SDT, DiemTichLuy)
values 
	(101, 'Nguyen Trong Binh', '0377446622', 112),
	(102, 'Vo Thi Thu Cuc', '0741233114', 67),
	(103, 'Nguyen Ho Hai Dang', '0754121112', 79),
	(104, 'Pham Minh Tu', '0934567890', 85),
	(105, 'Tran Thi Lan', '0912345678', 92),
	(106, 'Le Quang Hieu', '0987654321', 110),
	(107, 'Doan Thi Lan Anh', '0908765432', 75),
	(108, 'Hoang Minh Hoang', '0945678901', 68),
	(109, 'Nguyen Thi Thanh', '0932123456', 55),
	(110, 'Tran Minh Tam', '0916547890', 63),
	(111, 'Le Thi Thanh Hoa', '0986543210', 80),
	(112, 'Do Thi Bao Ngoc', '0904321098', 90),
	(113, 'Phan Thi Mai', '0912456789', 77),
	(114, 'Nguyen Thi Kim Lan', '0938765432', 85),
	(115, 'Tran Thi Kim Chi', '0918654321', 91),
	(116, 'Hoang Minh Quan', '0923456789', 99),
	(117, 'Le Quang Thanh', '0934890123', 65),
	(118, 'Nguyen Thanh Son', '0956789012', 70),
	(119, 'Pham Thi Mai Lan', '0903345678', 72),
	(120, 'Truong Thi Lan Anh', '0943218765', 88),
	(121, 'Do Thi Thu Hoai', '0932154789', 61),
	(122, 'Le Thi Thu Trang', '0913245678', 82),
	(123, 'Tran Thi Lan Huong', '0951234567', 69),
	(124, 'Nguyen Quang Hieu', '0941237890', 95),
	(125, 'Hoang Thi Thu Hien', '0927654321', 74),
	(126, 'Phan Thi Lan Anh', '0905678901', 86),
	(127, 'Do Thi Bao Nhien', '0912156789', 78),
	(128, 'Tran Minh Luong', '0943567890', 65),
	(129, 'Le Thi Thu Quyen', '0931894567', 93),
	(130, 'Nguyen Thi Thu Hoai', '0908901234', 80);

Insert Into Employee (MaNV, TenNV, ChucVu, SDT, NgayBatDau)
values
	(1, 'Le Van Tam', 'Nhan vien ban hang', '0301122334', '2022-01-10'),
	(2, 'Tran Thi My Nu', 'Quan ly', '0903344556', '2021-05-15'),
	(3, 'Nguyen Minh Tu', 'Nhan vien ban hang', '0934567890', '2023-03-01'),
	(4, 'Pham Thi Lan', 'Nhan vien ban hang', '0912345678', '2020-07-20'),
	(5, 'Hoang Thi Kim Anh', 'Nhan vien ban hang', '0987654321', '2022-09-10');

Insert Into Product (MaSP, TenSP, DonGia, TinhTrang, HinhAnh)
values 
	(1, '1 Mieng ga ran', 35000, 'Het hang', '1-Fried-Chicken.jpg'),
    (2, '2 Mieng ga ran', 70000, 'Co san', '2-Fried-Chicken.jpg'),
    (3, '3 Mieng ga ran', 104000, 'Het hang', '3-Fried-Chicken.jpg'),
    (4, '6 Mieng ga ran', 204000, 'Co san', '6-Fried-Chicken.jpg'),
    (5, '1 Mieng dui ga quay', 75000, 'Co san', 'JB.jpg'),
    (6, '1 Mieng phi le ga quay', 39000, 'Het hang', 'MOD-PHI_LE_GA-QUAY.jpg'),
    (7, '3 Canh ga Hot Wings', 54000, 'Co san', '3-HW.jpg'),
    (8, '5 Canh ga Hot Wings', 85000, 'Het hang', '5-HW.jpg'),
    (9, 'Ga vien (vua)', 38000, 'Co san', 'POP-R.jpg'),
    (10, 'Ga vien (lon)', 64000, 'Het hang', 'POP-L.jpg'),
    (11, 'Burger Zinger', 54000, 'Co san', '3-HW.jpg'),
    (12, 'Burger Zinger', 54000, 'Het hang', 'Burger-Zinger.jpg'),
    (13, 'Burger Tom', 45000, 'Co san', 'Burger-Shrimp.jpg'),
    (14, 'Burger Ga quay Flava', 54000, 'Het hang', 'Burger-Flava.jpg'),
    (15, 'Mi Y ga vien', 40000, 'Co san', 'MI-Y-GA-VIEN.jpg'),
    (16, 'Mi Y ga Zinger', 58000, 'Het hang', 'MI-Y-GA-ZINGER.jpg'),
    (17, 'Mi Y ga ran', 64000, 'Co san', 'MI-Y-GA-RAN.jpg'),
    (18, 'Salad Hat', 38000, 'Co san', 'salad-hat.jpg'),
    (19, 'Salad Pop', 45000, 'Co san', 'salad-pop.jpg'),
    (20, '3 Ca thanh', 40000, 'Het hang', 'ca-thanh.jpg'),
    (21, '4 Pho mai vien', 36000, 'Co san', 'pho-mai-vien.jpg'),
    (22, 'Khoai tay chien (vua)', 19000, 'Het hang', 'khoai-tay-vua.jpg'),
    (23, 'Khoai tay chien lon', 28000, 'Co san', 'khoai-tay-lon.jpg'),
    (24, 'Khoai tay nghien (vua)', 12000, 'Co san', 'khoai-tay-nghien-vua.jpg'),
    (25, 'Khoai tay nghien (lon)', 22000, 'Het hang', 'khoai-tay-nghien-lon.jpg'),
    (26, 'Khoai tay ngien (dai)', 31000, 'Co san', 'khoai-tay-dai.jpg'),
    (27, 'Bap cai tron (vua)', 12000, 'Het hang', 'bap-cai-vua.jpg'),
    (28, 'Bap cai tron (lon)', 22000, 'Co san', 'bap-cai-lon.jpg'),
    (29, '1 Banh trung', 18000, 'Co san', 'banh-trung-1.jpg'),
    (30, '4 Banh trung', 58000, 'Het hang', 'banh-trung-4.jpg'),
    (31, '2 vien khoai mon kim sa', 26000, 'Co san', 'khoai-mon-kim-sa-2.jpg'),
    (32, '3 vien khoai mon kim sa', 34000, 'Co san', 'khoai-mon-kim-sa-3.jpg'),
    (33, '2 thanh bi pho mai', 29000, 'Het hang', 'bi-pho-mai-2.jpg'),
    (34, '3 thanh bi pho mai', 42000, 'Co san', 'bi-pho-mai-3.jpg'),
    (35, 'Pepsi Lon', 19000, 'Co san', 'pepsi-lon.jpg'),
    (36, '7Up Lon', 19000, 'Het hang', '7up-lon.jpg'),
    (37, 'Aquafina 500ml', 15000, 'Co san', 'aquafina-500ml.jpg'),
    (38, 'Tra Dao', 24000, 'Co san', 'tra-dao.jpg'),
    (39, '1 So-co-la Sua da', 20000, 'Het hang', 'socola-sua-da.jpg'),
    (40, '1 So-co-la Sua nong', 20000, 'Co san', 'socola-sua-nong.jpg'),
    (41, 'Tra chanh Lipton (vua)', 12000, 'Co san', 'tra-chanh-vua.jpg'),
    (42, 'Tra chanh Lipton (Lon)', 17000, 'Het hang', 'tra-chanh-lon.jpg'),
    (43, 'Pepsi khong ca lo', 19000, 'Co san', 'pepsi-khong-calories.jpg'),
    (44, 'Lon Sting', 19000, 'Het hang', 'sting-lon.jpg'),
    (45, 'Combo ga ran 1', 59000, 'Co san', 'combo-ga-ran-1.jpg'),
    (46, 'Combo ga ran 2', 89000, 'Het hang', 'combo-ga-ran-2.jpg'),
    (47, 'Combo ga quay', 117000, 'Co san', 'combo-ga-quay.jpg'),
    (48, 'Combo Phi-le ga quay', 84000, 'Het hang', 'combo-phi-le-ga-quay.jpg'),
    (49, 'Combo Burger Tom', 67000, 'Co san', 'combo-burger-tom.jpg'),
    (50, 'Combo Burger Zinger', 77000, 'Het hang', 'combo-burger-zinger.jpg'),
    (51, 'Combo mi y ga vien', 47000, 'Co san', 'combo-mi-y-ga-vien.jpg'),
    (52, 'Combo mi y ga Zinger', 67000, 'Het hang', 'combo-mi-y-ga-zinger.jpg'),
    (53, 'Combo Box Meal Pasta Popcorn', 77000, 'Co san', 'combo-pasta-popcorn.jpg'),
    (54, 'Combo Box Meal Pasta Zinger', 99000, 'Het hang', 'combo-pasta-zinger.jpg'),
    (55, 'Combo nhom 2', 127000, 'Co san', 'combo-nhom-2.jpg'),
    (56, 'Combo nhom 3', 160000, 'Het hang', 'combo-nhom-3.jpg'),
	(57, 'Combo nhom 4', 192000, 'Co san', 'combo-nhom-4.jpg'),
	(58, 'Khoai lang ken', 25000, 'Co san', 'Khoai-lang-ken.jpg'),
	(59, 'Khoai lang chien (nho)', 20000, 'Het hang', 'Khai-lang-chien-nho.jpg'),
	(60, 'Khoai lang chien (lon)', 30000, 'Co san', 'Khai-lang-chien-lon.jpg');

Insert Into Invoice(MaHD, Makhachhang, Manhanvien, ThoigianTT, TongTien, HinhThucTT, SoTienNhan)
values
	(1, 106, 1, '2024-11-21 10:00:00', 569000, 'The', 569000),
    (2, 112, 4, '2024-11-21 11:20:30', 361000, 'Tien mat', 365000),
    (3, 104, 3, '2024-11-21 14:30:10', 221000, 'Chuyen khoan', 221000),
    (4, 115, 2, '2024-11-22 13:45:50', 139000, 'The', 139000),
    (5, 103, 5, '2024-11-22 16:00:00', 128000, 'Tien mat', 130000),
    (6, 110, 4, '2024-11-23 12:10:10', 160000,'Chuyen khoan', 160000),
    (7, 119, 1, '2024-11-24 09:05:25', 125000, 'The', 125000),
    (8, 101, 5, '2024-11-24 17:15:00', 52000,'Tien mat', 55000),
    (9, 117, 2, '2024-11-24 19:45:10', 331000, 'Chuyen khoan', 331000),
    (10, 118, 3, '2024-11-25 10:30:00', 372000, 'The', 372000),
    (11, 108, 1, '2024-11-26 12:05:00', 254000, 'Tien mat', 255000),
    (12, 109, 4, '2024-11-26 14:25:30', 160000, 'The', 160000),
    (13, 116, 2, '2024-11-27 15:40:45', 142000, 'Chuyen khoan', 142000),
    (14, 105, 3, '2024-11-27 16:50:10', 252000, 'Tien mat', 252000),
    (15, 113, 5, '2024-11-27 17:00:00', 432000, 'The', 432000),
    (16, 102, 1, '2024-11-28 09:25:10', 412000, 'Chuyen khoan', 412000),
    (17, 107, 4, '2024-11-28 11:10:45', 123000, 'Tien mat', 125000),
    (18, 114, 2, '2024-11-29 13:20:30', 113000, 'The', 113000),
    (19, 111, 5, '2024-11-28 14:30:00', 64000, 'Chuyen khoan', 64000),
    (20, 120, 3, '2024-11-28 15:05:15', 46000, 'Tien mat', 50000),
	(21, 103, 5, '2024-11-29 09:30:25', 50000, 'Tien mat', 50000),
    (22, 118, 3, '2024-11-29 10:45:10', 365000, 'Chuyen khoan', 365000),
    (23, 102, 1, '2024-11-29 12:15:00', 46000, 'The', 46000),
    (24, 109, 4, '2024-11-29 13:30:30', 286000, 'Tien mat', 286000),
    (25, 115, 2, '2024-11-29 14:00:15', 245000, 'Chuyen khoan', 245000),
    (26, 104, 1, '2024-11-29 16:00:05', 320000, 'Tien mat', 350000 ),
    (27, 107, 5, '2024-11-29 17:05:25', 18000, 'The', 18000),
    (28, 116, 3, '2024-11-29 18:30:35', 102000, 'Chuyen khoan', 102000),
    (29, 120, 2, '2024-11-29 19:10:45', 84000, 'Tien mat', 84000),
    (30, 110, 4, '2024-11-29 20:00:00', 57000, 'The', 57000),
    (31, 113, 1, '2024-11-30 09:20:10', 29000, 'Chuyen khoan', 29000),
    (32, 119, 5, '2024-11-30 10:50:50', 40000, 'Tien mat', 40000),
    (33, 101, 2, '2024-11-30 11:30:30', 20000, 'Chuyen khoan', 20000),
    (34, 108, 4, '2024-11-30 12:45:55', 210000, 'Tien mat', 210000),
    (35, 105, 3, '2024-11-30 13:55:25', 234000,  'The', 234000),
    (36, 112, 1, '2024-11-30 14:25:15', 54000, 'Tien mat', 55000),
    (37, 114, 2, '2024-11-30 15:35:35', 76000, 'Chuyen khoan', 76000),
    (38, 111, 5, '2024-11-30 16:10:25', 382000, 'The', 382000),
    (39, 106, 3, '2024-11-30 17:40:10', 56000, 'Tien mat', 60000),
    (40, 117, 4, '2024-11-30 18:50:00', 95000, 'Chuyen khoan', 96000);


Insert Into Invoice_detail(MaHoaDon, MaSanPham, SoLuong, Thanhtien)
values
	(1, 5, 3, 225000),
    (1, 4, 1, 204000),
    (1, 2, 2, 140000),
    (2, 9, 1, 38000),
    (2, 13, 3, 135000),
    (2, 15, 2, 80000),
    (2, 7, 2, 108000),
    (3, 18, 2, 76000),
    (3, 17, 1, 64000),
    (3, 19, 1, 45000),
    (3, 21, 1, 36000),
    (4, 23, 3, 84000),
    (4, 24, 2, 24000),
    (4, 26, 1, 31000),
    (5, 31, 2, 52000),
    (5, 28, 1, 22000),
    (5, 29, 3, 54000),
    (6, 32, 1, 34000),
    (6, 34, 3, 126000),
    (7, 37, 1, 15000),
    (7, 35, 2, 38000),
    (7, 38, 3, 72000),
    (8, 40, 2, 40000),
    (8, 41, 1, 12000),
    (9, 45, 1, 59000),
    (9, 43, 2, 38000),
    (9, 47, 2, 234000),
    (10, 49, 3, 201000),
    (10, 53, 1, 77000),
    (10, 51, 2, 94000),
    (11, 55, 2, 254000),
    (12, 56, 1, 160000),
	(13, 6, 2, 78000),
    (13, 10, 1, 64000),
    (14, 11, 3, 162000),
    (14, 19, 2, 90000),
    (15, 12, 2, 108000),
    (15, 7, 6, 324000), 
    (16, 3, 2, 208000),  
    (16, 4, 1, 204000),  
    (17, 8, 1, 85000),  
    (17, 18, 1, 38000), 
    (18, 23, 2, 56000),
    (18, 22, 3, 57000), 
    (19, 35, 1, 19000), 
    (19, 37, 3, 45000), 
    (20, 27, 2, 24000),
    (20, 25, 1, 22000), 
    (21, 24, 2, 24000), 
    (21, 31, 1, 26000),
    (22, 49, 2, 134000),
    (22, 53, 3, 231000),
    (23, 41, 1, 12000),
    (23, 42, 2, 34000),
    (24, 44, 1, 19000),
    (24, 46, 3, 267000),
    (25, 48, 2, 168000),
    (25, 50, 1, 77000),
    (26, 56, 2, 320000),
    (27, 29, 1, 18000),
    (28, 32, 3, 102000),
    (29, 34, 2, 84000),
    (30, 36, 3, 57000),
    (31, 33, 1, 29000),
    (32, 40, 2, 40000),
    (33, 39, 1, 20000),
	(34, 2, 3, 210000), 
    (35, 5, 2, 150000),
	(35, 48, 1, 840000),
    (36, 7, 1, 54000),
    (37, 9, 2, 76000),  
    (38, 11, 1, 54000),
	(38, 48, 3, 252000),
	(38, 18, 2, 76000), 
    (39, 23, 2, 56000),
    (40, 35, 5, 95000);

Insert Into Promotion (MaKM, ThoigianHL, DieuKien, MucGiamGia)
Values
	(1, '2024-11-10 00:00:01', 'Danh cho khach tung la nhan vien', 10),
	(2, '2024-12-12 12:00:00', 'Black friday cho tat ca khach hang', 5),
	(3, '2024-11-11 00:00:01', 'Danh cho khach hang tren 100 diem', 15);

Insert Into Customer_Promotion (Ma_KH, Ma_KM)
values
	(104,1),
	(106,1),
	(118,1),
	(101,3),
	(105,3),
	(106,3),
	(112,3),
	(115,3),
	(116,3),
	(124,3),
	(129,3)

--1. Chọn ra danh sách tăng dần theo Ma_KH và MaKM bao gồm Ma_KH, Hoten, SDT, DiemTichLuy, MaKM, DieuKien, MucGiamGia cua nhung nguoi co ma giam gia 
Select Ma_KH, Hoten, SDT, DiemTichLuy, MaKM, DieuKien, MucGiamGia
From (Customer_Promotion inner join Promotion on Ma_KM = MaKM) inner join Customer on Ma_KH = MaKH
Order by Ma_KH, MaKM

--2. Tính tổng mức giảm giá cuối cùng của từng người có mã giảm giá
Select Ma_KH, Hoten, sum(MucGiamGia)
From (Customer_Promotion inner join Promotion on Ma_KM = MaKM) inner join Customer on Ma_KH = MaKH
Group by Ma_KH, Hoten

--3. Danh sách tổng tiền của những người có mua hàng (chưa qua giảm giá)
SELECT MaKhachHang, Hoten, sum(TongTien)
FROM Invoice inner join Customer on Makhachhang = MaKH
GROUP BY MaKhachHang, Hoten

--4. Tính tổng số tiền các khách hàng phải thanh toán sau khi áp dụng mã giảm giá
SELECT B.MaKhachHang, D.Hoten , A*(1-TotalDiscount/100) as Tien
FROM 
  (SELECT MaKhachHang, sum(TongTien) as A
   FROM Invoice
   GROUP BY MaKhachHang) AS B
INNER JOIN 
  (SELECT CP.Ma_KH, C.Hoten, SUM(P.MucGiamGia) AS TotalDiscount
   FROM (Customer_Promotion CP
         INNER JOIN Promotion P ON CP.Ma_KM = P.MaKM)
         INNER JOIN Customer C ON CP.Ma_KH = C.MaKH
   GROUP BY CP.Ma_KH, C.Hoten) AS D
ON B.MaKhachHang = D.Ma_KH;

--5. In ra loại sản phẩm được mua với số lượng từ ít đến nhiều
select A.MaSanPham, B.TenSP,A.SL
from (select MaSanPham, sum(SoLuong) as SL
	From Invoice_detail
	group by MaSanPham) as A 
	inner join
	(select TenSP, MaSP from product) as B 
on A.MaSanPham = B.MaSP
order by A.SL; 

--6. In ra những khách hàng là thành viên nhưng không mua hàng
select MaKH, Hoten, SDT, DiemTichLuy
from Customer
where not exists (select * from Invoice where Customer.MaKH = Invoice.Makhachhang)  

--7. In ra thông tin của nhân viên bán được nhiều hàng nhất (dựa trên tổng tiền chưa qua giảm giá của khách hàng)
select A.MaNV, A.TenNV, A.SoTienBanDuoc
from (select MaNV, TenNV, sum(TongTien) as SoTienBanDuoc
from invoice inner join employee on invoice.Manhanvien = Employee.MaNV
group by MaNV, TenNV) as A
where SoTienBanDuoc = (select max(SoTienBanDuoc)
						from (select sum(TongTien) as SoTienBanDuoc
							  from invoice
							  inner join employee on invoice.Manhanvien = employee.MaNV
							  group by invoice.Manhanvien) as B);

--8. In ra chi tiết hóa đơn của khách hàng có mã 108 đã từng mua chưa qua giảm giá sắp xếp theo số tiền mua từ thấp đến cao
select MaHD, HoTen, TenNV,ThoigianTT, TongTien, HinhThucTT, SoTienNhan, (Sotiennhan-Tongtien) as Sotientralai
from (Invoice inner join Employee on Invoice.Manhanvien = Employee.MaNV) inner join Customer on Invoice.Makhachhang = Customer.MaKH
where Makhachhang = '108'
Order by Sotiennhan

--9. Tìm danh sách nhân viên bán hàng có tham gia ít nhất 3 hóa đơn
select A.Manhanvien, employee.TenNV, A.B as [So hoa don]
from ((select Manhanvien, count(Manhanvien) as B from Invoice group by Manhanvien) as A inner join employee on A.Manhanvien = employee.MaNV)

--10. Khách hàng có tổng số tiền chi (Chua qua giam gia) từ ngày 24/11 đến ngày 26/11 lớn hơn 500k
select MaKH, Hoten, sum(TongTien)
from Invoice inner join Customer on Invoice.Makhachhang = Customer.MaKH
Where Invoice.ThoiGianTT between '2024-11-24 00:00:00' and '2024-11-26 23:59:59'
group by MaKH, Hoten
Having sum(Tongtien) >=300000

--11. Tìm ra món ăn có doanh thu bán hàng lớn hơn 500k
select MaSanPham, TenSP, sum(ThanhTien)
from invoice_detail inner join product on invoice_detail.MaSanPham = product.MaSP
group by MaSanPham, TenSP
Having sum(ThanhTien)>=400000

--12. Khách hàng có số điểm tích lũy cao nhất và tổng số tiền đã mua hàng, và số tiền sau khi qua giảm giá (nếu có)
select MaKH, HoTen, DiemTichLuy, sum(TongTien), sum((1-MucGiamGia/100)*TongTien)
from (customer inner join Invoice on customer.MaKH = Invoice.Makhachhang) inner join (Customer_Promotion inner join Promotion on Ma_KM = MaKM) on MaKH = Ma_KH
group by MaKH, Hoten, DiemTichLuy
Having Diemtichluy = (select max(diemtichluy)
					from customer)

--13. In ra tổng số tiền trả bằng Chuyển khoản của các khách hàng có dùng chuyển khoản
select MaKH, HoTen, sum(Sotiennhan) as A
from customer inner join Invoice on customer.MaKH = Invoice.Makhachhang
where HinhThucTT = 'Chuyen khoan'
group by MaKH, HoTen

--14. Tìm ra khách hàng có tổng số tiền đã thanh toán bằng thẻ lớn nhất
select B.MaKH, B.HoTen, B.A
from (select MaKH, HoTen, sum(Sotiennhan) as A
from customer inner join Invoice on customer.MaKH = Invoice.Makhachhang
where HinhThucTT = 'The'
group by MaKH, HoTen) as B
where A = (select max(A)
			from (select Makhachhang, sum(Sotiennhan) as A
			from Invoice 
			where HinhThucTT = 'The'
			group by Makhachhang) as B);

--15. Tìm ra những sản phẩm có sẵn hàng nhưng không có người mua
select MaSP, TenSP
from product 
where Tinhtrang = 'Co san' and not exists (select MaSanPham from Invoice_detail where Product.MaSP = Invoice_detail.MaSanPham)

--16. Tính số tiền đã thanh toán bằng tiền mặt, chuyển khoản, thẻ của tất cả các khách hàng thành viên
select MaKH, Hoten, TM, CK, T, TT
from Customer left outer join (select MaKhachHang, sum(Sotiennhan) as TM
								from invoice
								where HinhThucTT = 'Tien mat'
								group by MaKhachHang) as TMa on Customer.MaKH = TMa.Makhachhang 
			  left outer join  
								(select MaKhachHang, sum(Sotiennhan) as CK
								from invoice
								where HinhThucTT = 'Chuyen khoan'
								group by MaKhachHang) as CKh on Customer.MaKH = CKh.Makhachhang
			  left outer join
								(select MaKhachHang, sum(Sotiennhan) as T
								from invoice
								where HinhThucTT = 'The'
								group by MaKhachHang) as The on Customer.MaKH = The.Makhachhang 
			  left outer join
								(select MaKhachHang, sum(Sotiennhan) as TT
								from invoice
								group by MaKhachHang) as TTong on Customer.MaKH = TTong.Makhachhang 

--17.In ra những khách hàng thanh toán bằng cả hai hình thức chuyển khoản và thẻ
select MaKH, Hoten
from Customer join (select MaKhachHang
							from invoice
							where HinhThucTT = 'Chuyen khoan'
							group by MaKhachHang) as TMa on Customer.MaKH = TMa.Makhachhang 
			  join  
					(select MaKhachHang
						from invoice
						where HinhThucTT = 'The'
						group by MaKhachHang) as CKh on Customer.MaKH = CKh.Makhachhang

--18. In ra thông tin ngày thu được nhiều tiền nhất và số tiền từng loại, hình thức thanh toán phổ biến nhất ngày đó
select B1.Ngay, TongTienTheoNgay, TM, CK, T, 
CASE 
    WHEN TM >= CK AND TM >= T THEN 'Tien mat'
    WHEN CK >= TM AND CK >= T THEN 'Chuyen khoan'
    ELSE 'The'
END AS [Hinh thuc thanh toan pho bien]
from (select A.Ngay, A.TongTienTheoNgay
		from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
			FROM Invoice
			GROUP BY CONVERT(DATE, ThoigianTT)) as A
		where TongTienTheoNgay = (select max(TongTienTheoNgay)
									from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
											FROM Invoice
											GROUP BY CONVERT(DATE, ThoigianTT)) as B)) as B1 
		inner join
			(select C.Ngay, sum(D.SoTienNhan) as TM
			from (select A.Ngay
				from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
					FROM Invoice
					GROUP BY CONVERT(DATE, ThoigianTT)) as A
				where TongTienTheoNgay = (select max(TongTienTheoNgay)
											from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
													FROM Invoice
													GROUP BY CONVERT(DATE, ThoigianTT)) as B)) as C inner join (select CONVERT(DATE, ThoigianTT) as Day, SoTienNhan,HinhThucTT
																												from invoice) as D
																												on C.Ngay = D.Day
																												where D.HinhThucTT = 'Tien mat'
																												group by C.Ngay) as B2 on B1.Ngay = B2.Ngay inner join
	(select C.Ngay, sum(D.SoTienNhan) as CK
	from (select A.Ngay
		from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
			FROM Invoice
			GROUP BY CONVERT(DATE, ThoigianTT)) as A
		where TongTienTheoNgay = (select max(TongTienTheoNgay)
									from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
											FROM Invoice
											GROUP BY CONVERT(DATE, ThoigianTT)) as B)) as C inner join (select CONVERT(DATE, ThoigianTT) as Day, HinhThucTT, Sotiennhan
																										from invoice) as D
																										on C.Ngay = D.Day
	where D.HinhThucTT = 'Chuyen khoan'
	group by C.Ngay) as B3 on B1.Ngay = B3.Ngay inner join 

	(select C.Ngay, sum(D.SoTienNhan) as T
	from (select A.Ngay
		from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
			FROM Invoice
			GROUP BY CONVERT(DATE, ThoigianTT)) as A
		where TongTienTheoNgay = (select max(TongTienTheoNgay)
									from (SELECT CONVERT(DATE, ThoigianTT) AS Ngay, SUM(Sotiennhan) AS TongTienTheoNgay
											FROM Invoice
											GROUP BY CONVERT(DATE, ThoigianTT)) as B)) as C inner join (select CONVERT(DATE, ThoigianTT) as Day, HinhThucTT, Sotiennhan
																										from invoice) as D
																										on C.Ngay = D.Day
	where D.HinhThucTT = 'The'
	group by C.Ngay) as B4 on B1.Ngay = B4.Ngay

-- 19. In ra số tiền mà nhân viên phải trả lại sau khi thanh toán của mỗi hóa đơn của các khách hàng
select MaHD, MaKhachHang, TongTien, COALESCE(SUM(MucGiamGia), 0) as SoPhanTramGiam, Sotiennhan, (sotiennhan - (1-COALESCE(SUM(MucGiamGia), 0)/100)*TongTien) as TienTraLai
from (invoice left outer join Customer_Promotion on Invoice.Makhachhang = Customer_Promotion.Ma_KH) left outer join Promotion on Customer_Promotion.Ma_KM = Promotion.MaKM
Group by MaHD, MaKhachHang, TongTien, SoTienNhan

--20. Tính số tiền tiết kiệm được của tất cả các khách hàng có mua hàng (phần tiền được giảm giá trong tất cả các hóa đơn)
select A.MaKhachHang, Sum(A.TienTietKiem) as TienTietKiemDuoc
from (select invoice.MaKhachHang, TongTien, (COALESCE(SUM(MucGiamGia), 0)/100)*TongTien as TienTietKiem
		from (invoice left outer join Customer_Promotion on Invoice.Makhachhang = Customer_Promotion.Ma_KH) left outer join Promotion on Customer_Promotion.Ma_KM = Promotion.MaKM
		Group by invoice.MaKhachHang, TongTien) as A
group by A.Makhachhang