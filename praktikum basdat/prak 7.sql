insert into ruang(noruang,blokgedung,lantai,fungsi,luas,kapasitas)
    VALUES
    ('A201', 'A', '2', "Lab komputer", 72, 50),
    ('B101', 'B', '1', "Ruang Kuliah", 60, 40),
    ('B102', 'B', '1', "Ruang Kuliah", 60, 45),
    ('B201', 'B', '2', "Ruang Kuliah", 70, 50),
    ('B202', 'B', '2', "Ruang Kuliah", 75, 60),
    ('B203', 'B', '2', "Lab Komputer", 50, 40),
    ('B303', 'B', '3', "Ruang Kuliah", 72, 50);

Select * from ruang where (ruang <> "Ruang Seminar" and ruang <> "Ruang Tamu") and luas > 50;