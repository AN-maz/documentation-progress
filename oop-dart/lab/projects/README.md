# 🚀 Projects — Capstone Dart OOP

Kumpulan project besar yang menggabungkan **beberapa pertemuan sekaligus**. Kerjakan setelah Pertemuan 3 selesai.

## Aturan Umum

- Satu project = satu file `snake_case.dart` di folder ini.
- Boleh memakai class dari pertemuan mana pun; jangan menyalin kode — pakai `import` kalau perlu.
- Setiap project minimal punya: 1 class dengan enkapsulasi (`_` + getter), 1 turunan/interface, dan 1 penanganan error (`try`/`on`).
- Wajib `dart analyze` bersih dan output sesuai brief.
- Simpan versi jawabanmu di `solusi/` (nama sama) kalau ingin pembanding.

## Daftar Project

| # | Project | Pertemuan yang dipakai | Status |
| - | ------- | ---------------------- | ------ |
| 1 | [`perpustakaan.dart`](perpustakaan.dart) — sistem peminjaman buku | 1, 2, 3 | [ ] |
| 2 | [`restoran.dart`](restoran.dart) — pemesanan menu + struk | 1, 2, 3 | [ ] |

---

## Project 1 — Sistem Perpustakaan

### Fitur

1. `class Buku` — `isbn`, `judul`, `penulis`, `stok`; `==` berdasarkan `isbn`.
2. `abstract class Anggota` dengan `nama`, `id`, abstract getter `batasPinjam` (jumlah buku maksimal), dan abstract method `String get tipe`.
3. Turunan: `AnggotaUmum` (batas 2), `AnggotaPremium` (batas 5).
4. `class Peminjaman` — `anggota`, `buku`, `tanggalPinjam` (`DateTime`), `hariPinjam`; getter `terlambat` dan `denda` (Rp2.000/hari lewat batas 7 hari).
5. `class Perpustakaan` — daftar buku & peminjaman; method `pinjam()` yang melempar:
   - `BukuTidakAdaException` kalau stok habis,
   - `BatasPinjamException` kalau anggota sudah mencapai batas.
6. `main()` — simulasi: pinjam beberapa buku, paksa dua error di atas, kembalikan satu buku, cetak rekap denda memakai `fold`.

### Target output (garis besar)

```text
=== PERPUSTAKAAN ===
Pinjam: Purwa (umum) -> Laskar Pelangi
Pinjam: Purwa (umum) -> Bumi Manusia
Gagal: batas pinjam Purwa sudah 2 buku
Gagal: stok 'Filosofi Teras' habis
Kembali: Bumi Manusia
Total denda: Rp0
```

---

## Project 2 — Restoran

### Fitur

1. `enum KategoriMenu { makanan, minuman, cemilan }` dengan `pajak` (mis. 10%, 8%, 0%).
2. `class Menu` — `kode`, `nama`, `harga`, `kategori`; `==` berdasarkan `kode`.
3. `sealed class StatusPesanan` — `Baru`, `Diproses`, `Selesai`; `switch` expression untuk label & warna status (string).
4. `class ItemPesanan` — `menu`, `jumlah`, getter `subtotal`; `operator +` untuk menggabung item dengan menu sama.
5. `class Pesanan` — daftar item, `status`, method `tambah()`, `bayar()` yang mengembalikan `Struk`.
6. `class Struk` — override `toString()` yang mencetak item, subtotal, pajak per kategori, dan total.
7. `main()` — pesan 4 item (2 di antaranya menu sama, untuk menguji `+`), proses sampai selesai, cetak struk.

### Target output (garis besar)

```text
=== PESANAN #A01 ===
Nasi Goreng x2      Rp50.000
Es Teh x3           Rp15.000
--- STATUS: Diproses -> Selesai
Subtotal            Rp65.000
Pajak (makanan 10%) Rp5.000
Pajak (minuman 8%)  Rp1.200
Total               Rp71.200
```
