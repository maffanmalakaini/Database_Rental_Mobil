-- Menampilkan kerusakan yang lebih dari 10 juta
SELECT *
FROM jadwal
WHERE jadwal_id IN (
  SELECT jadwal_id
  FROM kerusakan
  WHERE biaya_kerusakan > 10000000
);

-- menampilkan transaksi yang dilakukan oleh orang terntentu
SELECT *
FROM transaksi
WHERE pelanggan_id IN (
  SELECT customer_id
  FROM customers
  WHERE fname = 'Budi'
);

-- menampilkan harga sewa tertinggi 
SELECT *
FROM cars
WHERE harga_sewa = (
  SELECT MAX(harga_sewa)
  FROM cars
);
