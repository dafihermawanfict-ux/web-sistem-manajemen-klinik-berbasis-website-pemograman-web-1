CREATE DATABASE IF NOT EXISTS db_manajemen_klinik CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_manajemen_klinik;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS payments,prescription_items,prescriptions,examinations,appointments,doctor_schedules,medicines,doctors,patients,polis,users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,nama VARCHAR(100) NOT NULL,username VARCHAR(50) NOT NULL UNIQUE,password VARCHAR(255) NOT NULL,role ENUM('admin','dokter','petugas') NOT NULL DEFAULT 'petugas',status ENUM('aktif','nonaktif') NOT NULL DEFAULT 'aktif',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE patients(id INT AUTO_INCREMENT PRIMARY KEY,nama VARCHAR(120) NOT NULL,nik VARCHAR(20) UNIQUE,jenis_kelamin ENUM('Laki-laki','Perempuan') NOT NULL,tanggal_lahir DATE,no_hp VARCHAR(25),alamat TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE polis(id INT AUTO_INCREMENT PRIMARY KEY,nama VARCHAR(100) NOT NULL,keterangan TEXT);
CREATE TABLE doctors(id INT AUTO_INCREMENT PRIMARY KEY,nama VARCHAR(120) NOT NULL,sip VARCHAR(60),spesialisasi VARCHAR(100),no_hp VARCHAR(25),tarif_konsultasi DECIMAL(12,2) NOT NULL DEFAULT 0,poli_id INT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,CONSTRAINT fk_doctor_poli FOREIGN KEY(poli_id) REFERENCES polis(id) ON DELETE SET NULL);
CREATE TABLE doctor_schedules(id INT AUTO_INCREMENT PRIMARY KEY,dokter_id INT NOT NULL,hari VARCHAR(15) NOT NULL,jam_mulai TIME NOT NULL,jam_selesai TIME NOT NULL,CONSTRAINT fk_schedule_doctor FOREIGN KEY(dokter_id) REFERENCES doctors(id) ON DELETE CASCADE);
CREATE TABLE appointments(id INT AUTO_INCREMENT PRIMARY KEY,pasien_id INT NOT NULL,dokter_id INT NOT NULL,tanggal DATE NOT NULL,keluhan TEXT,status ENUM('menunggu','diperiksa','selesai','batal') DEFAULT 'menunggu',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,CONSTRAINT fk_appointment_patient FOREIGN KEY(pasien_id) REFERENCES patients(id),CONSTRAINT fk_appointment_doctor FOREIGN KEY(dokter_id) REFERENCES doctors(id),INDEX idx_appointment_date(tanggal));
CREATE TABLE examinations(id INT AUTO_INCREMENT PRIMARY KEY,appointment_id INT NOT NULL UNIQUE,tekanan_darah VARCHAR(30),suhu DECIMAL(4,1),berat_badan DECIMAL(5,2),diagnosis TEXT,tindakan TEXT,catatan TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,CONSTRAINT fk_exam_appointment FOREIGN KEY(appointment_id) REFERENCES appointments(id));
CREATE TABLE medicines(id INT AUTO_INCREMENT PRIMARY KEY,nama VARCHAR(120) NOT NULL,kategori VARCHAR(80),satuan VARCHAR(30),stok INT NOT NULL DEFAULT 0,harga DECIMAL(12,2) NOT NULL DEFAULT 0,kedaluwarsa DATE,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE prescriptions(id INT AUTO_INCREMENT PRIMARY KEY,examination_id INT NOT NULL,tanggal DATE NOT NULL,catatan TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,CONSTRAINT fk_prescription_exam FOREIGN KEY(examination_id) REFERENCES examinations(id));
CREATE TABLE prescription_items(id INT AUTO_INCREMENT PRIMARY KEY,prescription_id INT NOT NULL,medicine_id INT NOT NULL,jumlah INT NOT NULL DEFAULT 1,aturan_pakai VARCHAR(150),harga_satuan DECIMAL(12,2) NOT NULL DEFAULT 0,CONSTRAINT fk_item_prescription FOREIGN KEY(prescription_id) REFERENCES prescriptions(id) ON DELETE CASCADE,CONSTRAINT fk_item_medicine FOREIGN KEY(medicine_id) REFERENCES medicines(id));
CREATE TABLE payments(id INT AUTO_INCREMENT PRIMARY KEY,appointment_id INT NOT NULL UNIQUE,biaya_konsultasi DECIMAL(12,2) NOT NULL DEFAULT 0,biaya_obat DECIMAL(12,2) NOT NULL DEFAULT 0,diskon DECIMAL(12,2) NOT NULL DEFAULT 0,total DECIMAL(12,2) NOT NULL DEFAULT 0,status ENUM('belum_lunas','lunas') DEFAULT 'belum_lunas',metode ENUM('tunai','transfer','qris','bpjs') DEFAULT 'tunai',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,CONSTRAINT fk_payment_appointment FOREIGN KEY(appointment_id) REFERENCES appointments(id));
-- Password admin awal: admin123 (hash dibuat oleh password_hash PHP).
INSERT INTO users(nama,username,password,role) VALUES
('Administrator Klinik','admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin');
INSERT INTO polis(nama,keterangan) VALUES ('Umum','Poli pelayanan umum'),('Gigi','Poli kesehatan gigi dan mulut'),('Anak','Poli kesehatan anak');
INSERT INTO doctors(nama,sip,spesialisasi,no_hp,tarif_konsultasi,poli_id) VALUES
('dr. Andi Pratama','SIP-001','Dokter Umum','081234567890',75000,1),
('drg. Sinta Maharani','SIP-002','Dokter Gigi','081234567891',100000,2);
INSERT INTO patients(nama,nik,jenis_kelamin,tanggal_lahir,no_hp,alamat) VALUES
('Budi Santoso','3201000000000001','Laki-laki','1998-04-12','081200000001','Jakarta'),
('Siti Aminah','3201000000000002','Perempuan','2000-09-21','081200000002','Jakarta');
INSERT INTO medicines(nama,kategori,satuan,stok,harga,kedaluwarsa) VALUES
('Paracetamol 500 mg','Analgesik','Tablet',100,1500,'2027-12-31'),
('Vitamin C','Vitamin','Tablet',80,2000,'2027-10-31');
