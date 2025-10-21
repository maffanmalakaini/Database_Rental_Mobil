-- ===============================
-- MASTER TABLES
-- ===============================

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    fname VARCHAR(60),
    lname VARCHAR(60),
    alamat TEXT,
    no_hp VARCHAR(30),
    email VARCHAR(120)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    fname VARCHAR(60),
    lname VARCHAR(60),
    alamat TEXT,
    no_hp VARCHAR(30),
    email VARCHAR(120),
    jabatan VARCHAR(60),
    password_hash VARCHAR(200)
);

CREATE TABLE drivers (
    driver_id SERIAL PRIMARY KEY,
    fname VARCHAR(60),
    lname VARCHAR(60),
    alamat TEXT,
    no_hp VARCHAR(30),
    sim VARCHAR(50),
    pengalaman INT,
    biaya_driver INT
);

CREATE TABLE cars (
    car_id SERIAL PRIMARY KEY,
    model VARCHAR(60),
    tahun INT,
    merk VARCHAR(60),
    warna VARCHAR(30),
    power VARCHAR(60),
    harga_sewa INT
);

-- ===============================
-- TRANSAKSI (header)
-- ===============================

CREATE TABLE transaksi (
    nota VARCHAR(30) PRIMARY KEY,
    pelanggan_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    karyawan_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    tanggal_transaksi DATE NOT NULL
);

-- ===============================
-- JADWAL (header)
-- 1 transaksi bisa punya beberapa mobil (jadwal sewa)
-- ===============================

CREATE TABLE jadwal (
    jadwal_id SERIAL PRIMARY KEY,
    nota VARCHAR(30) REFERENCES transaksi(nota) ON DELETE CASCADE,
    tanggal_sewa DATE NOT NULL,
    tanggal_kembali DATE NOT NULL
);

-- ===============================
-- DETAIL hubungan many-to-many
-- (car, driver) per jadwal → 100% 5NF
-- ===============================

CREATE TABLE jadwal_detail (
    jadwal_id INT REFERENCES jadwal(jadwal_id) ON DELETE CASCADE,
    car_id INT REFERENCES cars(car_id) ON DELETE CASCADE,
    driver_id INT REFERENCES drivers(driver_id) ON DELETE CASCADE,
    PRIMARY KEY (jadwal_id, car_id, driver_id)
);

-- ===============================
-- KERUSAKAN (per jadwal)
-- ===============================

CREATE TABLE kerusakan (
    kerusakan_id SERIAL PRIMARY KEY,
    jadwal_id INT REFERENCES jadwal(jadwal_id) ON DELETE CASCADE,
    deskripsi TEXT,
    biaya_kerusakan INT
);

-- ===============================
-- FOTOS (per kerusakan)
-- ===============================

CREATE TABLE fotos (
    foto_id SERIAL PRIMARY KEY,
    foto_path VARCHAR(255),
    kerusakan_id INT REFERENCES kerusakan(kerusakan_id) ON DELETE CASCADE,
    deskripsi TEXT
);
