-- PHẦN 2: ĐỊNH NGHĨA DỮ LIỆU - DDL
-- 1. Create: Tạo Database có tên ClinicManagement.
create database ClinicManagement;
use ClinicManagement;

-- 2. Create: Tạo 4 bảng trên với các ràng buộc dữ liệu phù hợp (Khóa chính, khóa ngoại).
create table Medicines (
	medicine_id int primary key auto_increment,
    drug_name varchar(100) not null,
	measurement_unit varchar(30) not null,
    unit_price decimal(12, 0) check(unit_price >= 0) not null,
	stock int check(stock >= 0) not null
);

create table Patients (
	patient_id int primary key auto_increment,
    full_name varchar(100) not null,
	dob date not null,
    phone_number varchar(15) null,
	address varchar(255) not null
);

create table MedicalRecord (
	medical_record_id int primary key auto_increment,
    examination_date date not null,
	disease varchar(255) not null,
    patient_id int,
    foreign key (patient_id) references Patients(patient_id)
);

create table PrescriptionDetail (
	prescription_id int primary key auto_increment,
    quantity_supplied int check(quantity_supplied > 0) not null,
	dosage varchar(50) not null,
    patient_id int,
    medicine_id int,
	foreign key (medicine_id) references Medicines(medicine_id),
    foreign key (patient_id) references Patients(patient_id)
);

-- 3. Alter: Thêm cột Ma_BHYT (Mã bảo hiểm y tế, kiểu văn bản) vào bảng Patient.
alter table Patients
add health_insurance_code varchar(100);

-- 4. Alter: Đổi tên cột Đơn vị tính thành Don_Vi.
alter table Medicines
rename measurement_unit to measurement_unit;

-- 5. Drop: Viết câu lệnh xóa bảng Prescription_Detail và bảng Medical_Record.
drop table PrescriptionDetail;
drop table MedicalRecord;


-- PHẦN 3: THAO TÁC DỮ LIỆU - DML
-- 1. Insert: Thêm ít nhất 5 bản ghi cho mỗi bảng 
-- (Dữ liệu cần có sự liên kết giữa các bảng qua khóa ngoại).
insert into Medicines (drug_name, measurement_unit, unit_price, stock)
values
	('Sủi hạ sốt', 'Viên', 10000, 1000),
    ('Thuốc tiêu chảy', 'Hộp', 15000, 1200),
    ('Thuốc đau đầu', 'Viên', 1200, 4000),
    ('Bổ phế Nam Hảo', 'Chai', 54000, 1000),
    ('Sủi C', 'viên', 4000, 10000),
    ('Amoxicillin', 'viên', 2000000, 100);
    
insert into Patients (full_name, dob, phone_number, address, health_insurance_code)
values
	('Nguyen Van A', '1980-01-10', 0888999777, 'Lạng Sơn', 'VN001'),
	('Nguyen Thi B', '1940-12-03', 0247693759, 'Đà Nẵng', 'VN002'),
	('Cao Van C', '2013-03-17', null, 'Cao Bằng', 'VN003'),
	('Thai Cong D', '2000-04-29', 0928571067, 'Thanh Hóa', 'VN004'),
	('Vo Nhat M', '2007-03-11', 0175218981, 'Vĩnh Long', 'VN005'),
    ('Nguyen Kim N', '2006-11-13', 0899822441, 'Hồ Chí Minh', 'VN006');
    
insert into MedicalRecord (examination_date, disease, patient_id)
values
	('2026-01-10', 'Sốt cao', 1),
	('2026-12-03', 'Tiêu chảy', 2),
	('2026-03-17', 'Đau đầu', 3),
	('2026-04-29', 'Viêm họng độ 2', 4),
	('2026-06-11', 'Thiếu Vitamin', 5),
    ('2026-07-23', 'Không rõ', 5);
    
insert into PrescriptionDetail (quantity_supplied, dosage, patient_id, medicine_id)
values
	(10, '2 viên/ngày', 5, 1),
	(1, '2 viên/ngày', 2, 2),
	(10, '2 viên/ngày', 1, 3),
	(1, '2 nắp/ngày', 3, 4),
	(5, '1 viên/ngày', 4, 5),
    (3, '1 viên/ngày', 6, 6);
      
-- 2. Update: Tăng Đơn giá thêm 5% cho tất cả các loại thuốc có đơn vị tính là 'Hộp'.
set SQL_SAFE_UPDATES = 0;
update Medicines 
set unit_price = unit_price + unit_price * 0.05
where measurement_unit = 'Hộp';
set SQL_SAFE_UPDATES = 1;

-- 3. Delete: Xóa thông tin những bệnh nhân chưa cung cấp Số điện thoại (SĐT là NULL).
delete from PrescriptionDetail
where patient_id = 3;

delete from MedicalRecord
where patient_id = 3;

set SQL_SAFE_UPDATES = 0;
delete from Patients
where phone_number is null;
set SQL_SAFE_UPDATES = 1;


-- PHẦN 4: TRUY VẤN DỮ LIỆU - SELECT
-- 1. Tìm tất cả các loại thuốc có đơn giá nằm trong khoảng từ 
-- 50,000 VNĐ đến 200,000 VNĐ.
select * from Medicines where unit_price >= 50000 and unit_price <= 200000;

-- 2. Hiển thị Họ tên bệnh nhân và 
-- Mã phiếu khám của những người đã đến khám bệnh trong tháng 6 năm 2026.
select Patients.full_name, MedicalRecord.medical_record_id from MedicalRecord
inner join Patients on MedicalRecord.patient_id = Patients.patient_id;
where ;

-- 3. Liệt kê danh sách Tên thuốc đã được kê trong phiếu khám có mã là 'PK001'.
select Medicines.drug_name from MedicalRecord
inner join Patients on MedicalRecord.patient_id = Patients.patient_id
inner join PrescriptionDetail on PrescriptionDetail.patient_id = Patients.patient_id
inner join Medicines on PrescriptionDetail.medicine_id = Medicines.medicine_id
where MedicalRecord.medical_record_id = 1;

-- 4. Tìm thông tin những bệnh nhân (Họ tên, SĐT, Địa chỉ) 
-- đã từng được kê loại thuốc có tên là 'Amoxicillin'.
select Patients.full_name , Patients.phone_number , Patients.address from PrescriptionDetail
inner join Patients on PrescriptionDetail.patient_id = Patients.patient_id
inner join Medicines on PrescriptionDetail.medicine_id = Medicines.medicine_id
where Medicines.drug_name = 'Amoxicillin';

-- 5. Hiển thị chi tiết (Mã phiếu khám, Tên thuốc, Số lượng cấp, Liều dùng) 
-- của các lượt cấp phát thuốc có đơn vị tính là 'Viên'.
select MedicalRecord.medical_record_id, Medicines.drug_name, PrescriptionDetail.quantity_supplied, PrescriptionDetail.dosage from PrescriptionDetail
inner join Medicines on PrescriptionDetail.medicine_id = Medicines.medicine_id
inner join Patients on PrescriptionDetail.patient_id = Patients.patient_id
inner join MedicalRecord on Patients.patient_id = MedicalRecord.patient_id
where Medicines.measurement_unit = 'Viên';