-- Tao CSDL quan ly cua hang ga ran KFC
Create database FastFoodKFC;

Use FastFoodKFC;

CREATE TABLE Customer (
    MaKH INT PRIMARY KEY,
    HoTen VARCHAR(30) NULL,
    SDT VARCHAR(15) NULL,
    DiemTichLuy INT NULL
);

CREATE TABLE Employee (
    MaNV INT PRIMARY KEY,
    TenNV VARCHAR(30) NULL,
    ChucVu VARCHAR(30) NOT NULL CHECK (ChucVu IN ('Nhan vien ban hang', 'Quan ly')),
    SDT VARCHAR(15) NULL,
    NgayBatDau DATE NULL
);

CREATE TABLE Product (
    MaSP INT PRIMARY KEY,
    TenSP VARCHAR(50) NULL,
    DonGia DECIMAL(10,2) NULL,
    TinhTrang VARCHAR(30) NOT NULL CHECK (TinhTrang IN ('Co san', 'Het hang')),
    HinhAnh VARCHAR(255) NULL
);

CREATE TABLE Invoice (
    MaHD INT PRIMARY KEY,
    Makhachhang INT,
    Manhanvien INT NOT NULL,
    ThoiGianTT DATETIME,
    TongTien DECIMAL(10,2) NULL,
    HinhThucTT VARCHAR(30) NOT NULL CHECK (HinhThucTT IN ('Tien mat', 'The', 'Chuyen khoan')),
    SoTienNhan DECIMAL(10,2) NULL,
    FOREIGN KEY (Makhachhang) REFERENCES Customer(MaKH),
    FOREIGN KEY (Manhanvien) REFERENCES Employee(MaNV)
);

CREATE TABLE Invoice_detail (
    MaHoaDon INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuong INT NULL,
    ThanhTien DECIMAL(10,2),
    PRIMARY KEY (MaHoaDon, MaSanPham),
    FOREIGN KEY (MaHoaDon) REFERENCES Invoice(MaHD),
    FOREIGN KEY (MaSanPham) REFERENCES Product(MaSP)
);

CREATE TABLE Promotion (
    MaKM INT PRIMARY KEY,
    ThoiGianHL DATETIME NOT NULL,
    DieuKien TEXT NOT NULL,
    MucGiamGia DECIMAL(10,2) NOT NULL
);

CREATE TABLE Customer_Promotion (
    Ma_KH INT NOT NULL,
    Ma_KM INT NOT NULL,
    PRIMARY KEY (MA_KH, MA_KM),
    FOREIGN KEY (Ma_KH) REFERENCES Customer(MaKH),
    FOREIGN KEY (Ma_KM) REFERENCES Promotion(MaKM)
); 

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
	(129,3);
    