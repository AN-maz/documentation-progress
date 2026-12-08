# 🧪 Lab Pertemuan 3 — Advanced OOP & Dart Modern

Folder ini adalah ruang kerjakanmu untuk materi **Pertemuan 3 (OOP)**.

> 📖 Teori: [`materi/03-advanced-oop.md`](../../materi/03-advanced-oop.md)

## Peta Folder

```
lab/03-advanced-oop/
├── README.md                    # briefs latihan + checklist (kamu)
├── toko_daring.dart             # Project 3 — toko daring
├── exercises/
│   ├── latihan_01_extension.dart
│   ├── latihan_02_operator.dart
│   ├── latihan_03_factory_const.dart
│   ├── latihan_04_equality.dart
│   ├── latihan_05_enum_exception.dart
│   └── latihan_06_sealed_pattern.dart
└── solusi/
    └── toko_daring.dart         # referensi jawaban
```

## Cara Menjalankan

Dari root folder `oop-dart/`:

```bash
dart run lab/03-advanced-oop/toko_daring.dart
dart run lab/03-advanced-oop/exercises/latihan_06_sealed_pattern.dart
dart analyze lab/03-advanced-oop
```

## Latihan Kecil

| File                                           | Topik                                        | Status |
| ---------------------------------------------- | -------------------------------------------- | ------ |
| `exercises/latihan_01_extension.dart`          | `extension on String/int`, format rupiah      | [ ] |
| `exercises/latihan_02_operator.dart`           | `+` `-` `>` `==` + `hashCode`                 | [ ] |
| `exercises/latihan_03_factory_const.dart`      | redirecting, `const`, `factory` singleton     | [ ] |
| `exercises/latihan_04_equality.dart`           | `toString`/`==`/`hashCode` di `Set` & `Map`   | [ ] |
| `exercises/latihan_05_enum_exception.dart`     | enhanced enum, exception sendiri, `finally`   | [ ] |
| `exercises/latihan_06_sealed_pattern.dart`     | `sealed`, `switch` expression exhaustive      | [ ] |

## Project 3 — Toko Daring

Satu program yang memakai **hampir semua** fitur Pertemuan 3 sekaligus: enum, sealed class, exception, operator, equality, extension, dan typedef.

### Ketentuan

1. **`typedef Notifikasi = void Function(String pesan);`** — dipakai untuk callback notifikasi.
2. **`extension RupiahFormat on int`** — getter `rupiah` menghasilkan `Rp9.500.000` (pemisah titik ribuan).
3. **`enum MetodeBayar`** (enhanced) — `transfer('Transfer Bank', 0)`, `ewallet('E-Wallet', 2500)`, `cod('COD', 5000)`, dengan field `label` dan `biayaAdmin`.
4. **`sealed class Pembayaran`** + tiga `final class`: `PembayaranTransfer(bank)`, `PembayaranEwallet(provider)`, `PembayaranCod()`; masing-masing punya getter `ringkasan`, dan `Pembayaran` punya getter `biayaAdmin` dari enum.
5. **`class StokHabisException implements Exception`** — field `kode`, `diminta`, `tersedia`, dengan `toString()` yang informatif.
6. **`class Produk`** — `kode`, `nama`, `harga`, `stok`; `==` **berdasarkan `kode` saja** (dua object dengan kode sama dianggap produk yang sama), `hashCode` ikut, `toString()` memakai format rupiah.
7. **`class Keranjang`**
   - `Map<Produk, int>` privat + getter `items` (unmodifiable)
   - `tambah(Produk, int)` melempar `StokHabisException` kalau jumlah > stok
   - `operator +` untuk menggabungkan dua keranjang (produk sama → jumlah dijumlahkan)
   - getter `subtotal` dan `jumlahBarang`
   - `cetak()` merapikan kolom dengan `padRight`
8. **`String biayaAdminInfo(Pembayaran)`** — `switch` expression atas `bayar.metode` (tanpa `default`).
9. **`main()`**
   - dua keranjang lalu digabung dengan `+`;
   - cetak isi keranjang, subtotal, metode bayar, total (subtotal + biaya admin);
   - panggil `Notifikasi` hasil typedef;
   - uji `StokHabisException` di dalam `try`/`on`/`finally`;
   - buktikan `Map<Produk, int>` bisa ditemukan lewat object `Produk` **baru** dengan kode sama (membuktikan `==`/`hashCode` bekerja).

### Contoh hasil yang diharapkan

```text
=== TOKO DARING ===

--- KERANJANG (4 barang) ---
  Laptop x1            Rp9.500.000
  Mouse x3             Rp450.000
Subtotal: Rp9.950.000

--- PEMBAYARAN ---
Metode  : E-Wallet
Detail  : E-Wallet OVO
Admin   : biaya admin Rp2.500
Total   : Rp9.952.500
[notif] pesanan dikirim ke gudang

--- UJI STOK ---
gagal: P03 diminta 99, tersedia 5
transaksi selesai diproses

Nota berisi 2 jenis produk
Laptop ada di nota? true
```

### Checklist Penilaian

- [ ] `RupiahFormat` menghasilkan pemisah titik yang benar (`Rp9.500.000`, bukan `Rp9500000`).
- [ ] `Produk.==` hanya membandingkan `kode`, dan `hashCode` di-override.
- [ ] `Keranjang + Keranjang` **menggabungkan jumlah** produk yang sama, bukan menimpanya.
- [ ] `StokHabisException` dilempar dari `tambah()`, bukan dicetak di dalamnya.
- [ ] `switch` pada `MetodeBayar` tidak memakai `default` (harus exhaustive).
- [ ] `Pembayaran` benar-benar `sealed` dan turunannya `final`.
- [ ] `dart analyze` bersih.

> 💡 Bandingkan dengan [`solusi/toko_daring.dart`](solusi/toko_daring.dart). Perhatikan bagaimana `sealed` + `switch` membuat penambahan metode bayar baru langsung ditandai compiler.
