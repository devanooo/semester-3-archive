import re  

teks = "Pada hari Rabu tanggal 23 Oktober 2025, sebanyak 125 peserta mengikuti kelas dasar pemrograman"
angka = re.findall(r"\d+", teks)

print(angka)

