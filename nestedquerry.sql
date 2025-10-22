-- Jumlah transaksi tiap karyawan dibandingkan dengan rata-rata semua karyawan
SELECT e.employee_id, e.fname,
(SELECT COUNT(*) FROM transaksi t WHERE t.karyawan_id = e.employee_id) AS total_transaksi,
(SELECT AVG(cnt) FROM (
    SELECT COUNT(*) AS cnt FROM transaksi GROUP BY karyawan_id
) AS avg_table) AS rata_transaksi
FROM employees e;

-- Mobil yang memiliki lebih dari 2 foto kerusakan
SELECT c.model, c.merk
FROM cars c
WHERE c.car_id IN (
    SELECT jd.car_id
    FROM jadwal_detail jd
    JOIN jadwal j ON jd.jadwal_id = j.jadwal_id
    JOIN kerusakan k ON j.nota = k.nota
    WHERE k.kerusakan_id IN (
        SELECT kerusakan_id
        FROM fotos
        GROUP BY kerusakan_id
        HAVING COUNT(*) > 2
    )
);

-- Pelanggan menyewa mobil tertentu
SELECT cu.fname, cu.lname
FROM customers cu
WHERE cu.customer_id IN (
    SELECT t.pelanggan_id
    FROM transaksi t
    JOIN jadwal j ON t.nota = j.nota
    JOIN jadwal_detail jd ON j.jadwal_id = jd.jadwal_id
    JOIN cars c ON jd.car_id = c.car_id
    WHERE c.model = 'Avanza'
);

-- Mobil yang disewa oleh pelanggan dengan transaksi terbanyak
SELECT DISTINCT c.model, c.merk
FROM cars c
JOIN jadwal_detail jd ON c.car_id = jd.car_id
JOIN jadwal j ON jd.jadwal_id = j.jadwal_id
JOIN transaksi t ON j.nota = t.nota
WHERE t.pelanggan_id = (
    SELECT pelanggan_id
    FROM transaksi
    GROUP BY pelanggan_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- Driver yang paling sering disewa
SELECT d.fname, d.lname
FROM drivers d
WHERE d.driver_id = (
  SELECT jd.driver_id
  FROM jadwal_detail jd
  GROUP BY jd.driver_id
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

--  Mobil yang disewa oleh pelanggan dengan nama depan 'Bella'
SELECT DISTINCT c.model, c.merk
FROM cars c
JOIN jadwal_detail jd ON c.car_id = jd.car_id
JOIN jadwal j ON jd.jadwal_id = j.jadwal_id
JOIN transaksi t ON j.nota = t.nota
JOIN customers cu ON t.pelanggan_id = cu.customer_id
WHERE cu.fname = 'Bella';

-- Pelanggan yang menyewa mobil dengan harga sewa tertinggi
SELECT DISTINCT cu.fname, cu.lname
FROM customers cu
JOIN transaksi t ON cu.customer_id = t.pelanggan_id
JOIN jadwal j ON t.nota = j.nota
JOIN jadwal_detail jd ON j.jadwal_id = jd.jadwal_id
JOIN cars c ON jd.car_id = c.car_id
WHERE c.harga_sewa = (SELECT MAX(harga_sewa) FROM cars);

-- Driver dengan pengalaman di bawah 10 tahun
SELECT fname, lname, pengalaman
FROM drivers
WHERE pengalaman < (
  SELECT AVG(pengalaman) FROM drivers
)
AND pengalaman < 10;

-- Mobil yang rusak dengan biaya kerusakan di atas 1 juta
SELECT DISTINCT c.model, c.merk
FROM cars c
JOIN jadwal_detail jd ON c.car_id = jd.car_id
JOIN jadwal j ON jd.jadwal_id = j.jadwal_id
JOIN kerusakan k ON j.nota = k.nota
WHERE k.biaya_kerusakan > 1000000;

-- Pelanggan yang menyewa mobil di bulan Mei
SELECT cu.fname, cu.lname
FROM customers cu
WHERE cu.customer_id IN (
  SELECT t.pelanggan_id
  FROM transaksi t
  JOIN jadwal j ON t.nota = j.nota
  WHERE EXTRACT(MONTH FROM j.tanggal_sewa) = 5
    AND EXTRACT(YEAR FROM j.tanggal_sewa) = 2025
);

-- Pelanggan yang baru menyewa mobil satu kali
SELECT fname, lname
FROM customers
WHERE customer_id IN (
  SELECT pelanggan_id
  FROM transaksi
  GROUP BY pelanggan_id
  HAVING COUNT(*) = 1
);

-- Mobil yang belum memiliki foto kerusakan
SELECT DISTINCT c.model, c.merk
FROM cars c
JOIN jadwal_detail jd ON c.car_id = jd.car_id
JOIN jadwal j ON jd.jadwal_id = j.jadwal_id
JOIN kerusakan k ON j.nota = k.nota
WHERE k.kerusakan_id NOT IN (
    SELECT kerusakan_id FROM fotos
);

-- Jumlah karyawan berdasarkan jabatan
SELECT jabatan, jumlah
FROM (
  SELECT jabatan, COUNT(*) AS jumlah
  FROM employees
  GROUP BY jabatan
) AS sub_jabatan;

-- Karyawan yang melayani sedikit pelanggan di bulan tertentu
SELECT fname, lname
FROM employees
WHERE employee_id IN (
  SELECT karyawan_id
  FROM transaksi
  WHERE EXTRACT(MONTH FROM tanggal_transaksi) = 10
    AND EXTRACT(YEAR FROM tanggal_transaksi) = 2025
  GROUP BY karyawan_id
  HAVING COUNT(*) < (
    SELECT AVG(cnt)
    FROM (
      SELECT COUNT(*) AS cnt
      FROM transaksi
      WHERE EXTRACT(MONTH FROM tanggal_transaksi) = 10
        AND EXTRACT(YEAR FROM tanggal_transaksi) = 2025
      GROUP BY karyawan_id
    ) AS sub
  )
);

-- Urutan pelanggan berdasarkan jumlah sewa
SELECT fname, lname, jumlah_sewa
FROM (
  SELECT c.customer_id, c.fname, c.lname, COUNT(t.nota) AS jumlah_sewa
  FROM customers c
  JOIN transaksi t ON c.customer_id = t.pelanggan_id
  GROUP BY c.customer_id, c.fname, c.lname
) AS sub_pelanggan
ORDER BY jumlah_sewa DESC;
