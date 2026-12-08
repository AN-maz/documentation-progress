# 🧪 Lab Pertemuan 2 — Inheritance, Abstract, Interface & Mixin

Folder ini adalah ruang kerjakanmu untuk materi **Pertemuan 2 (OOP)**.

> 📖 Teori: [`materi/02-inheritance.md`](../../materi/02-inheritance.md)

## Peta Folder

```
lab/02-inheritance/
├── README.md                    # briefs latihan + checklist (kamu)
├── sistem_karyawan.dart         # Project 2 — sistem karyawan
├── exercises/
│   ├── latihan_01_extends.dart
│   ├── latihan_02_override.dart
│   ├── latihan_03_super_constructor.dart
│   ├── latihan_04_abstract.dart
│   ├── latihan_05_interface.dart
│   └── latihan_06_mixin.dart
└── solusi/
    └── sistem_karyawan.dart     # referensi jawaban
```

## Cara Menjalankan

Dari root folder `oop-dart/`:

```bash
dart run lab/02-inheritance/sistem_karyawan.dart
dart run lab/02-inheritance/exercises/latihan_01_extends.dart
dart analyze lab/02-inheritance
```

## Latihan Kecil

| File                                          | Topik                                       | Status |
| --------------------------------------------- | ------------------------------------------- | ------ |
| `exercises/latihan_01_extends.dart`           | `extends`, super parameter, pewarisan field  | [ ] |
| `exercises/latihan_02_override.dart`          | `@override`, `super.method()`, polymorphism  | [ ] |
| `exercises/latihan_03_super_constructor.dart` | `super(...)`, named constructor di child     | [ ] |
| `exercises/latihan_04_abstract.dart`          | `abstract class`, abstract getter/method     | [ ] |
| `exercises/latihan_05_interface.dart`         | `implements` banyak interface                | [ ] |
| `exercises/latihan_06_mixin.dart`             | `mixin`, `with`, `on`                        | [ ] |

## Project 2 — Sistem Karyawan

Buat penggajian sederhana yang memakai **abstract class + interface + mixin + polymorphism** dalam satu desain.

### Ketentuan

1. **`abstract class Karyawan`**
   - field `final String id`, `final String nama`
   - abstract getter `String get jabatan`
   - abstract method `double hitungGaji()`
   - `toString()` → `"<id> | <jabatan> | <nama> | Rp<gaji>"` (gaji dibulatkan dengan `toStringAsFixed(0)`)
2. **`abstract class BisaNaikPangkat`** — interface dengan satu method `void naikPangkat()`.
3. **`mixin BisaLembur`** — field `double tarifLemburPerJam = 50000` dan `double hitungLembur(int jam)`.
4. **Turunan**
   | Class              | Gaji                                | Ekstra                              |
   | ------------------ | ----------------------------------- | ----------------------------------- |
   | `KaryawanTetap`    | `gajiPokok + 1500000`               | `with BisaLembur`, `implements BisaNaikPangkat`, jabatan awal `Staf` |
   | `KaryawanKontrak`  | `tarifHarian * hariKerja`           | jabatan `Kontrak`                   |
   | `KaryawanMagang`   | `uangSaku`                          | jabatan `Magang`                    |
5. **`naikPangkat()`** pada `KaryawanTetap` — `Staf` → `Senior Staf` → `Manajer`, `gajiPokok` naik 20% setiap kali.
6. **`main()`**
   - `List<Karyawan>` berisi 2 tetap (satu sudah naik pangkat), 1 kontrak, 1 magang;
   - cetak tabel dengan header `--- DAFTAR KARYAWAN ---`;
   - total gaji memakai `fold`, gaji tertinggi memakai `reduce`;
   - lembur 3 jam untuk karyawan tetap pertama;
   - rekap jumlah karyawan per jabatan memakai `Map<String, int>` dan `update(..., ifAbsent: ...)`.

### Contoh hasil yang diharapkan

```text
=== SISTEM KARYAWAN ===

--- DAFTAR KARYAWAN ---
K01 | Staf | Purwa | Rp9500000 (tetap)
K02 | Senior Staf | Sinta | Rp12900000 (tetap)
K03 | Kontrak | Budi | Rp7000000
K04 | Magang | Rizky | Rp2000000

Total gaji   : Rp31400000
Gaji tertinggi: Sinta (Rp12900000)

Lembur Purwa 3 jam: Rp150000

--- JUMLAH PER JABATAN ---
Staf: 1
Senior Staf: 1
Kontrak: 1
Magang: 1
```

> Akhiran `(tetap)` muncul karena `KaryawanTetap` meng-override `toString()` dengan `${super.toString()} (tetap)` — contoh memanggil versi parent lalu menambah informasi. Silakan dihilangkan kalau ingin persis sama dengan format di ketentuan.

### Checklist Penilaian

- [ ] `Karyawan` benar-benar `abstract` (tidak bisa `Karyawan(...)`).
- [ ] `hitungGaji()` dan `jabatan` di-override di **ketiga** turunan.
- [ ] `BisaNaikPangkat` di-`implements`, bukan di-`extends`.
- [ ] `BisaLembur` di-`with`, dan `tarifLemburPerJam` bisa diubah per object.
- [ ] `List<Karyawan>` cukup untuk menampung semua turunan (tanpa `if` berisi `is`).
- [ ] `dart analyze` bersih.

> 💡 Bandingkan dengan [`solusi/sistem_karyawan.dart`](solusi/sistem_karyawan.dart). Desain boleh beda — yang dinilai: kontrak jelas, tidak ada duplikasi kode, dan polymorphism benar-benar dipakai.
