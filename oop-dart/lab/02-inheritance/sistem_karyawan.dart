// Project 2 — Sistem Karyawan
//
// Ikuti ketentuan pada lab/02-inheritance/README.md.
//
// TODO:
// 1. Buat `abstract class Karyawan` dengan:
//    - field final `id`, `nama`
//    - abstract getter `String get jabatan`
//    - abstract method `double hitungGaji()`
//    - override toString() -> "<id> | <jabatan> | <nama> | Rp<gaji>"
// 2. Buat interface `abstract class BisaNaikPangkat { void naikPangkat(); }`.
// 3. Buat `mixin BisaLembur` dengan field `tarifLemburPerJam` (default 50000)
//    dan method `double hitungLembur(int jam)`.
// 4. Buat tiga turunan:
//    - KaryawanTetap  : gajiPokok + tunjangan 1500000, with BisaLembur, implements BisaNaikPangkat
//                       jabatan awal 'Staf', naikPangkat() -> 'Senior Staf' lalu 'Manajer',
//                       gajiPokok naik 20% setiap naik pangkat
//    - KaryawanKontrak: tarifHarian * hariKerja, jabatan 'Kontrak'
//    - KaryawanMagang : uangSaku, jabatan 'Magang'
// 5. Di main():
//    - buat List<Karyawan> berisi 2 tetap (satu sudah naik pangkat), 1 kontrak, 1 magang
//    - cetak tabel dengan header
//    - hitung total gaji memakai fold
//    - cari gaji tertinggi memakai reduce
//    - hitung lembur 3 jam untuk karyawan tetap pertama
//    - cetak jumlah karyawan per jabatan memakai Map<String, int>
//
// Petunjuk:
// - Polymorphism: satu List<Karyawan> cukup untuk semua turunan.
// - whereType<KaryawanTetap>() untuk menyaring tipe tertentu.

void main() {
  print('=== SISTEM KARYAWAN ===');

  // TODO: mulai di sini
}
