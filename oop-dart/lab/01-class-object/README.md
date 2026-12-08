# 🧪 Lab Pertemuan 1 — OOP: Class & Object

Folder ini adalah ruang kerjakanmu untuk materi **Pertemuan 1 (OOP)**.

> 📖 Teori: [`materi/01-class-object.md`](../../materi/01-class-object.md)

## Peta Folder

```
lab/01-class-object/
├── README.md                     # briefs latihan + checklist (kamu)
├── profil_mahasiswa.dart         # Project 1 — profil mahasiswa
├── exercises/
│   ├── latihan_01_class_object.dart
│   ├── latihan_02_constructor.dart
│   ├── latihan_03_field.dart
│   ├── latihan_04_getter_setter.dart
│   └── latihan_05_tostring_cascade.dart
└── solusi/
    └── profil_mahasiswa.dart     # referensi jawaban
```

## Cara Menjalankan

Dari root folder `oop-dart/`:

```bash
dart run lab/01-class-object/profil_mahasiswa.dart
dart run lab/01-class-object/exercises/latihan_01_class_object.dart
dart analyze lab/01-class-object
```

## Latihan Kecil

| File                                        | Topik                                        | Status |
| ------------------------------------------- | -------------------------------------------- | ------ |
| `exercises/latihan_01_class_object.dart`    | class, object, field, method, `runtimeType`   | [ ] |
| `exercises/latihan_02_constructor.dart`     | constructor, named constructor, initializer list | [ ] |
| `exercises/latihan_03_field.dart`           | `final`, nullable, `late`, nilai awal         | [ ] |
| `exercises/latihan_04_getter_setter.dart`   | getter, setter, private `_`, validasi         | [ ] |
| `exercises/latihan_05_tostring_cascade.dart`| `toString()`, cascade `..`                    | [ ] |

## Project 1 — Profil Mahasiswa

Buat satu class `Mahasiswa` yang tidak pernah bisa berada dalam keadaan tidak valid, lalu tampilkan ringkasan beberapa mahasiswa.

### Ketentuan

1. **Field**
   - `nim` : `final String`
   - `nama` : `final String`
   - `umur` : `int`, default `18`
   - `_ipk` : `double` private
2. **Constructor** `Mahasiswa(this.nim, this.nama, {this.umur = 18, double ipk = 0})` dengan initializer list yang memvalidasi `ipk` (`0.0`–`4.0`). Nilai di luar rentang → `ArgumentError('IPK harus di antara 0.0 dan 4.0')`.
3. **Getter/Setter** `ipk` — setter memakai validasi yang sama, jadi `mhs.ipk = 5.0` juga ditolak.
4. **Getter `predikat`** — `A` (≥ 3.5), `B` (≥ 3.0), `C` (≥ 2.0), sisanya `D`.
5. **Getter `lulus`** — `true` kalau `ipk >= 2.0`.
6. **Method `ringkasan()`** — mengembalikan satu baris: `nim | nama | umur th | IPK 0.00 (D) | BELUM LULUS`.
7. **Override `toString()`** — format `Mahasiswa(nim, nama, ipk: ...)`.
8. **`main()`**
   - buat 3 mahasiswa: satu tanpa IPK, satu dengan named argument + cascade, satu IPK rendah;
   - cetak `ringkasan()` semuanya;
   - cetak jumlah yang lulus memakai `where()`;
   - bungkus percobaan `c.ipk = 5.0` dengan `try`/`on ArgumentError` dan cetak pesan errornya;
   - cetak satu object langsung (menguji `toString()`).

### Contoh hasil yang diharapkan

```text
=== PROFIL MAHASISWA ===
2024001 | Purwa | 18 th | IPK 0.00 (D) | BELUM LULUS
2024002 | Budi | 22 th | IPK 3.75 (A) | LULUS
2024003 | Sinta | 18 th | IPK 1.90 (D) | BELUM LULUS
Lulus: 1 dari 3 mahasiswa
gagal set IPK: IPK harus di antara 0.0 dan 4.0
Mahasiswa(2024001, Purwa, ipk: 0.0)
```

### Checklist Penilaian

- [ ] `nim` dan `nama` benar-benar `final` (tidak bisa diubah setelah dibuat).
- [ ] IPK tidak valid ditolak **dari constructor** dan **dari setter**.
- [ ] `predikat` dan `lulus` dibuat sebagai getter, bukan field yang disimpan.
- [ ] `ringkasan()` memakai `toStringAsFixed(2)` sehingga `0` tercetak `0.00`.
- [ ] `toString()` di-override dan `@override` ditulis.
- [ ] `dart analyze` bersih (tanpa warning baru).

> 💡 Setelah selesai, bandingkan dengan [`solusi/profil_mahasiswa.dart`](solusi/profil_mahasiswa.dart). Beda implementasi itu wajar — yang penting perilakunya sama.
