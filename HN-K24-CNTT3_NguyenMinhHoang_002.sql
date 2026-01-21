create database final;
use final;

-- PHẦN 1: THIẾT KẾ CSDL & CHÈN DỮ LIỆU
create table Customers(
    customerId primary key,
    fullName varchar(100) primary key,
    phoneNumber unique,
    email 
);

create table Insurance_Packages(
    packageId
);

create table Policies(
);

create table Claims(
);

create table Claim_Processing_Log(
);

insert into Customers(Customer_ID, Full_Name, Phone_Number, Email, Join_Date) values
('C001', 'Nguyen Hoang Long', '0901112223', 'long.nh@gmail.com', '2024-01-15'),
('C002', 'Tran Thi Kim Anh', '0988877766', 'anh.tk@yahoo.com', '2024-03-10'),
('C003', 'Le Hoang Nam', '0903334445', 'nam.lh@outlook.com', '2025-05-20'),
('C004','Pham Minh Duc', '0355556667', 'duc.pm@gmail.com', '2025-08-12'),
('C005', 'Hoang Thu Thao', '0779998881', 'thao.ht@gmail.com', '2026-01-01');

insert into Insurance_Packages(Package_ID, Package_Name, Max_Limit, Base_Premium) values
('PKG01', 'Bảo hiểm Sức khỏe Gold', '500,000,000', '5,000,000'),
('PKG02', 'Bảo hiểm Ô tô Liberty', '1,000,000,000', '15,000,000'),
('PKG03', 'Bảo hiểm Nhân thọ An Bình', '2,000,000,000', '25,000,000'),
('PKG04', 'Bảo hiểm Du lịch Quốc tế', '100,000,000', '1,000,000'),
('PKG05', 'Bảo hiểm Tai nạn 24/7', '200,000,000', '2,500,000');

insert into Policies(Policy_ID, Customer_ID, Package_ID, Start_Date, End_Date, Status) values
('POL101', 'C001', 'PKG01', '2024-01-15', '2025-01-15', 'Expired'),
('POL102', 'C002', 'PKG02', '2024-03-10', '2026-03-10', 'Active'),
('POL103', 'C003', 'PKG03', '2025-05-20', '2035-05-20', 'Active'),
('POL104', 'C004', 'PKG04', '2025-08-12', '2025-09-12', 'Expired'),
('POL105', 'C005', 'PKG05', '2026-01-01', '2027-01-01', 'Active');

insert into Claims(Claim_ID, Policy_ID, Claim_Date, Claim_Amount, Status) values
('CLM901', 'POL102', '2024-06-15', '12,000,000', 'Approved'),
('CLM902', 'POL103', '2025-10-20', '50,000,000', 'Pending'),
('CLM903', 'POL101', '2024-11-05', '5,500,000', 'Approved'),
('CLM904', 'POL105', '2026-01-15', '2,000,000', 'Rejected'),
('CLM905', 'POL102', '2025-02-10', '120,000,000', 'Approved');

insert into Claim_Processing_Log(Log_ID, Claim_ID, Action_Detail, Recorded_At, Processor) values
('L001', 'CLM901', 'Đã nhận hồ sơ hiện trường', '2024-06-15 09:00', 'Admin_01'),
('L002', 'CLM901', 'Chấp nhận bồi thường xe tai nạn', '2024-06-20 14:30', 'Admin_01'),
('L003', 'CLM902', 'Đang thẩm định hồ sơ bệnh án', '2025-10-21 10:00', 'Admin_02'),
('L004', 'CLM904', 'Từ chối do lỗi cố ý của khách hàng', '2026-01-16 16:00', 'Admin_03'),
('L005', 'CLM905', 'Đã thanh toán qua chuyển khoản', '2025-02-15 08:30', 'Accountant_01');

-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN
-- Câu 1:
